From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plex
Date: Wed, 13 Aug 2025 13:51:59 +0000
Message-ID: <433054.c3184031101@nixpkgs.nixlore.dev>
In-Reply-To: <433054@nixpkgs.nixlore.dev>
References: <433054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433054#issuecomment-3184031101
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens to me too, I think it might be coming from cloudflare, if you curl -v things you see this at the end:
```
} [5 bytes data]
> GET /plex-media-server-new/1.41.9.9961-46083195d/debian/plexmediaserver_1.41.9.9961-46083195d_amd64.deb HTTP/2
> Host: downloads.plex.tv
> User-Agent: curl/8.14.1
> Accept: */*
> 
{ [5 bytes data]
* Request completely sent off
{ [5 bytes data]
< HTTP/2 403 
< date: Wed, 13 Aug 2025 13:49:38 GMT
< content-type: application/xml
< cf-ray: 96e8ad49eb044cbc-MSP
< x-amz-request-id: BWQD1ST7G4SR175F
< x-amz-id-2: kinTInjEsNf3FIfLWkEPBGF1wFBRWB3Voqll634gPOun6DSml+ZhwtWSmmRDrJl5DXPK/4RW1gs=
< cf-cache-status: MISS
< set-cookie: _cfuvid=7B_0UppbF6hZpMyFnJ0fS4CJt1l17La0FOvx6mA.bnQ-1755092978401-0.0.1.1-604800000; path=/; domain=.plex.tv; HttpOnly; Secure; SameSite=None
< server: cloudflare
< 
{ [5 bytes data]
100   243    0   243    0     0    844      0 --:--:-- --:--:-- --:--:--   846
* Connection #0 to host downloads.plex.tv left intact
```
If I recall cf-cache-status miss means cloudflare can't contact the upstream to return the file as a proxy?

edit: I was wrong, so this came from upstream https://developers.cloudflare.com/cache/concepts/cache-responses/#miss
