From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wpsoffice
Date: Sun, 24 Aug 2025 21:44:19 +0000
Message-ID: <433016.c3218395954@nixpkgs.nixlore.dev>
In-Reply-To: <433016@nixpkgs.nixlore.dev>
References: <433016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433016#issuecomment-3218395954
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There surely is a problem with current WPS servers:

  Request sent from Czech Republic, Prague (matches Nix hash)
```shell
$ curl -I http://wdl1.pcfg.cache.wpscdn.com/wpsdl/wpsoffice/download/linux/11723/wps-office_11.1.0.11723.XA_amd64.deb
HTTP/1.1 200 OK
Server: Byte-nginx
Content-Type: binary/octet-stream
Content-Length: 318892996
Connection: keep-alive
Accept-Ranges: bytes
Age: 544686
Cache-Control: max-age=2592000
Etag: "84baf5a32dfc373cf2dcf886a4ab5972-19"
Last-Modified: Mon, 18 Aug 2025 14:06:16 GMT
X-Amz-Id-2: djm8I0lRERAQNLpK9IIxbOGZrc93/+b+T+xaNOCiSz3pvR54oCqV7SaWnmZ2P1qkMO7eFGQDUPI=
X-Amz-Request-Id: PXBAMZE92CN3HC29
X-Amz-Server-Side-Encryption: AES256
X-Bdcdn-Cache-Status: TCP_HIT
X-Request-Id: 9501ecd66d82df096d553fee4a765c13
X-Request-Ip: 89.31.122.91
X-Response-Cache: edge_hit
X-Response-Cinfo: 89.31.122.91
X-Tt-Trace-Tag: id=5
Date: Sun, 24 Aug 2025 21:35:15 GMT
via: cache05.oversea-GM-FRA12
```
  From Russia, Moscow (does **not** match Nix cache)
```shell
$ curl -I http://wdl1.pcfg.cache.wpscdn.com/wpsdl/wpsoffice/download/linux/11723/wps-office_11.1.0.11723.XA_amd64.deb
HTTP/1.1 301 Moved Permanently
Server: Byte-nginx
Date: Sun, 24 Aug 2025 21:35:45 GMT
Content-Type: text/html
Content-Length: 242
Connection: keep-alive
Location: https://ds.cache.wpscdn.com/wps-official-website/404.html
via: cache09.oversea-RU-MOW6
x-request-ip: 95.24.153.224
x-tt-trace-tag: id=5
x-request-id: 6f32bde3da497a361494bde7ad2ae108
x-response-cinfo: 95.24.153.224
x-response-cache: miss
```
  Diff
```diff
1c1
< HTTP/1.1 200 OK
---
> HTTP/1.1 301 Moved Permanently
3,4c3,5
< Content-Type: binary/octet-stream
< Content-Length: 318892996
---
> Date: Sun, 24 Aug 2025 21:35:45 GMT
> Content-Type: text/html
> Content-Length: 242
6,21c7,13
< Accept-Ranges: bytes
< Age: 544686
< Cache-Control: max-age=2592000
< Etag: "84baf5a32dfc373cf2dcf886a4ab5972-19"
< Last-Modified: Mon, 18 Aug 2025 14:06:16 GMT
< X-Amz-Id-2: djm8I0lRERAQNLpK9IIxbOGZrc93/+b+T+xaNOCiSz3pvR54oCqV7SaWnmZ2P1qkMO7eFGQDUPI=
< X-Amz-Request-Id: PXBAMZE92CN3HC29
< X-Amz-Server-Side-Encryption: AES256
< X-Bdcdn-Cache-Status: TCP_HIT
< X-Request-Id: 9501ecd66d82df096d553fee4a765c13
< X-Request-Ip: 89.31.122.91
< X-Response-Cache: edge_hit
< X-Response-Cinfo: 89.31.122.91
< X-Tt-Trace-Tag: id=5
< Date: Sun, 24 Aug 2025 21:35:15 GMT
< via: cache05.oversea-GM-FRA12
---
> Location: https://ds.cache.wpscdn.com/wps-official-website/404.html
> via: cache09.oversea-RU-MOW6
> x-request-ip: 95.24.153.224
> x-tt-trace-tag: id=5
> x-request-id: 6f32bde3da497a361494bde7ad2ae108
> x-response-cinfo: 95.24.153.224
> x-response-cache: miss
```
Surprisingly, **both** provide the identical binary.
