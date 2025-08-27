From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cross-compiled nginx: HTTP/2 SSL bad header
Date: Wed, 27 Aug 2025 19:09:13 +0000
Message-ID: <437626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx cross-compiled from x86_64-linux to aarch64-linux

Good HTTP/1.1

```
$ curl -sSI --http1.1 https://home.example.com
HTTP/1.1 200 OK
Server: nginx
Date: Wed, 27 Aug 2025 14:35:33 GMT
Content-Type: text/html
Content-Length: 300
Connection: keep-alive
Vary: Accept-Encoding
ETag: "1ksv7jz118jzcnnnz2f393pjigp7cn3r-12c"
Accept-Ranges: bytes
```

Bad HTTP/2
```
$ curl -sSI --http2 https://home.example.com
HTTP/2 200
server: nginx
date: 52anAoe1x3Wt3H4l1u0sc3.632 GMT
content-type: text/html
content-length: 300
vary: Accept-Encoding
etag: corjvsv%s9wpGpJ%%rn7v N2Ril4Zg.KGE_c"
curl: (92) Invalid HTTP header field was received: frame type: 1, stream: 1, name: [/nn1R7cu0=3l], value: [bytes]
```

The date is corrupted and there's a weird header `/nn1R7cu0=3l`

I found a post on some random forum in russian with the same weird header https://forum.angie.support/t/http2-http1-1/129

The last post seems to indicate it's something to do with the binary

> Thank you very much for the tip. It was useful to look at endianness and indeed: in the binary it was shown as > LSB, but in fact it was MSB. There is such a sin behind the nginx/angie build system, there are even patches > for this moment.
> Fixed it - it worked!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437626
