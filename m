From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spotify (Darwin)
Date: Fri, 10 Oct 2025 19:50:16 +0000
Message-ID: <450516.c3392119180@nixpkgs.nixlore.dev>
In-Reply-To: <450516@nixpkgs.nixlore.dev>
References: <450516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450516#issuecomment-3392119180
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be a resurgence of #411745 and #442057, wayback machine is redirecting the `20250912003756` snapshot to `20250910061522`:
```sh
$ cd $(mktemp -d)
$ nix shell nixpkgs#undmg
$ curl -O -L -v https://web.archive.org/web/20250912003756/https://download.scdn.co/SpotifyARM64.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* Host web.archive.org:443 was resolved.
* IPv6: (none)
* IPv4: 207.241.237.3
*   Trying 207.241.237.3:443...
* Connected to web.archive.org (207.241.237.3) port 443
* ALPN: curl offers h2,http/1.1
* (304) (OUT), TLS handshake, Client hello (1):
} [320 bytes data]
*  CAfile: /etc/ssl/cert.pem
*  CApath: none
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0* (304) (IN), TLS handshake, Server hello (2):
{ [122 bytes data]
* (304) (IN), TLS handshake, Unknown (8):
{ [19 bytes data]
* (304) (IN), TLS handshake, Certificate (11):
{ [5128 bytes data]
* (304) (IN), TLS handshake, CERT verify (15):
{ [264 bytes data]
* (304) (IN), TLS handshake, Finished (20):
{ [52 bytes data]
* (304) (OUT), TLS handshake, Finished (20):
} [52 bytes data]
* SSL connection using TLSv1.3 / AEAD-AES256-GCM-SHA384 / [blank] / UNDEF
* ALPN: server accepted h2
* Server certificate:
*  subject: CN=*.archive.org
*  start date: Dec 23 14:18:32 2024 GMT
*  expire date: Jan 24 14:18:32 2026 GMT
*  subjectAltName: host "web.archive.org" matched cert's "*.archive.org"
*  issuer: C=US; ST=Arizona; L=Scottsdale; O=GoDaddy.com, Inc.; OU=http://certs.godaddy.com/repository/; CN=Go Daddy Secure Certificate Authority - G2
*  SSL certificate verify ok.
* using HTTP/2
* [HTTP/2] [1] OPENED stream for https://web.archive.org/web/20250912003756/https://download.scdn.co/SpotifyARM64.dmg
* [HTTP/2] [1] [:method: GET]
* [HTTP/2] [1] [:scheme: https]
* [HTTP/2] [1] [:authority: web.archive.org]
* [HTTP/2] [1] [:path: /web/20250912003756/https://download.scdn.co/SpotifyARM64.dmg]
* [HTTP/2] [1] [user-agent: curl/8.7.1]
* [HTTP/2] [1] [accept: */*]
> GET /web/20250912003756/https://download.scdn.co/SpotifyARM64.dmg HTTP/2
> Host: web.archive.org
> User-Agent: curl/8.7.1
> Accept: */*
>
* Request completely sent off
< HTTP/2 302
< server: nginx
< date: Fri, 10 Oct 2025 19:40:50 GMT
< content-type: text/plain; charset=utf-8
< content-length: 0
< x-archive-redirect-reason: found capture at 20250910061522
< location: https://web.archive.org/web/20250910061522/https://download.scdn.co/SpotifyARM64.dmg
< server-timing: captures_list;dur=0.647582, exclusion.robots;dur=0.044428, exclusion.robots.policy;dur=0.031507, esindex;dur=0.012556, cdx.remote;dur=25.531068, LoadShardBlock;dur=512.143582, PetaboxLoader3.datanode;dur=166.820526, PetaboxLoader3.resolve;dur=227.376979
< x-app-server: wwwb-app201
< x-ts: 302
< x-tr: 604
< server-timing: TR;dur=0,Tw;dur=4,Tc;dur=0
< set-cookie: wb-p-SERVER=wwwb-app201; path=/
< x-rl: 0
< x-na: 0
< x-page-cache: BYPASS
< server-timing: BYPASS
< x-nid: -
< referrer-policy: no-referrer-when-downgrade
< permissions-policy: interest-cohort=()
< x-location: mp4
<
* Ignoring the response-body
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
* Connection #0 to host web.archive.org left intact
* Issue another request to this URL: 'https://web.archive.org/web/20250910061522/https://download.scdn.co/SpotifyARM64.dmg'
* Found bundle for host: 0x1012f8840 [can multiplex]
* Re-using existing connection with host web.archive.org
* [HTTP/2] [3] OPENED stream for https://web.archive.org/web/20250910061522/https://download.scdn.co/SpotifyARM64.dmg
* [HTTP/2] [3] [:method: GET]
* [HTTP/2] [3] [:scheme: https]
* [HTTP/2] [3] [:authority: web.archive.org]
* [HTTP/2] [3] [:path: /web/20250910061522/https://download.scdn.co/SpotifyARM64.dmg]
* [HTTP/2] [3] [user-agent: curl/8.7.1]
* [HTTP/2] [3] [accept: */*]
> GET /web/20250910061522/https://download.scdn.co/SpotifyARM64.dmg HTTP/2
> Host: web.archive.org
> User-Agent: curl/8.7.1
> Accept: */*
>
* Request completely sent off
  0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0< HTTP/2 200
< server: nginx
< date: Fri, 10 Oct 2025 19:40:54 GMT
< content-type: application/octet-stream
< content-length: 143190440
< x-archive-orig-connection: keep-alive
< x-archive-orig-content-length: 143190440
< x-archive-orig-x-amz-id-2: F95TiHxh0xslkIFtIKpI6YEftmQuYkdCxpaLF5vEu8Amc41KgI/Rxd4aQgJfiGhkA6t9jT9Rjkg=
< x-archive-orig-x-amz-request-id: K24AEJVFKYTAQGDW
< x-archive-orig-last-modified: Thu, 28 Aug 2025 07:22:27 GMT
< x-archive-orig-etag: "8e875fc652c9b3c313db53d39d75ef37-28"
< x-archive-orig-x-amz-server-side-encryption: AES256
< x-archive-orig-accept-ranges: bytes
< x-archive-orig-age: 1119145
< x-archive-orig-date: Wed, 10 Sep 2025 06:15:22 GMT
< x-archive-orig-x-served-by: cache-dub4396-DUB, cache-sjc10045-SJC
< x-archive-orig-x-cache: HIT, HIT
< x-archive-orig-x-cache-hits: 1152, 0
< x-archive-orig-access-control-allow-origin: *
< x-archive-orig-cache-control: max-age=315360000, no-transform
< cache-control: max-age=1800
< x-archive-guessed-content-type: application/x-bzip2
< accept-ranges: bytes
< memento-datetime: Wed, 10 Sep 2025 06:15:22 GMT
< link: <https://download.scdn.co/SpotifyARM64.dmg>; rel="original", <https://web.archive.org/web/timemap/link/https://download.scdn.co/SpotifyARM64.dmg>; rel="timemap"; type="application/link-format", <https://web.archive.org/web/https://download.scdn.co/SpotifyARM64.dmg>; rel="timegate", <https://web.archive.org/web/20211126032848/https://download.scdn.co/SpotifyARM64.dmg>; rel="first memento"; datetime="Fri, 26 Nov 2021 03:28:48 GMT", <https://web.archive.org/web/20250910061349/https://download.scdn.co/SpotifyARM64.dmg>; rel="prev memento"; datetime="Wed, 10 Sep 2025 06:13:49 GMT", <https://web.archive.org/web/20250910061522/https://download.scdn.co/SpotifyARM64.dmg>; rel="memento"; datetime="Wed, 10 Sep 2025 06:15:22 GMT", <https://web.archive.org/web/20251002075620/https://download.scdn.co/SpotifyARM64.dmg>; rel="next memento"; datetime="Thu, 02 Oct 2025 07:56:20 GMT", <https://web.archive.org/web/20251010104459/https://download.scdn.co/SpotifyARM64.dmg>; rel="last memento"; datetime="Fri, 10 Oct 2025 10:44:59 GMT"
< content-security-policy: default-src 'self' 'unsafe-eval' 'unsafe-inline' data: blob: archive.org web.archive.org web-static.archive.org wayback-api.archive.org athena.archive.org analytics.archive.org pragma.archivelab.org wwwb-events.archive.org
< x-archive-src: spn2-20250910085605/spn2-20250910061741-wwwb-spn27.us.archive.org-8006.warc.gz
< server-timing: captures_list;dur=1.107208, exclusion.robots;dur=0.058651, exclusion.robots.policy;dur=0.034612, esindex;dur=0.019565, cdx.remote;dur=159.827765, LoadShardBlock;dur=887.724884, PetaboxLoader3.datanode;dur=1066.162813, PetaboxLoader3.resolve;dur=550.404642, load_resource;dur=1963.024609
< x-app-server: wwwb-app222
< x-ts: 200
< x-tr: 3071
< server-timing: TR;dur=0,Tw;dur=21,Tc;dur=1
< set-cookie: wb-p-SERVER=wwwb-app222; path=/
< cache-control: private
< x-rl: 0
< x-na: 0
< x-page-cache: BYPASS
< server-timing: BYPASS
< x-nid: -
< referrer-policy: no-referrer-when-downgrade
< permissions-policy: interest-cohort=()
< x-location: mp4
<
{ [8192 bytes data]
100  136M  100  136M    0     0   530k      0  0:04:23  0:04:23 --:--:--  500k
* Connection #0 to host web.archive.org left intact
$ nix hash file SpotifyARM64.dmg
sha256-fTyACxbyIgg7EwIgnNvNerJGUwAVLP2bg0TMnOegWeQ=
$ undmg SpotifyARM64.dmg
$ open Spotify.app/Contents/
```
Quick look-ing `Info.plist` shows version 1.2.71.421
