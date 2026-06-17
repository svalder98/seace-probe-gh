#!/bin/bash
URL='https://prod2.seace.gob.pe/seacebus-uiwd-pub/buscadorPublico/buscadorPublico.xhtml'
UA='Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/124.0'
echo "GitHub runner IP: $(curl -s ifconfig.me)"
echo "SEACE response:"
curl -sSLk -A "$UA" -o /tmp/r.html -w "HTTP %{http_code} | size %{size_download}\n" "$URL"
head -c 200 /tmp/r.html
