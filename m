From: "ldare373" <ldare373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Wed, 13 Aug 2025 18:15:15 +0000
Message-ID: <433024.c3184996084@nixpkgs.nixlore.dev>
In-Reply-To: <433024@nixpkgs.nixlore.dev>
References: <433024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433024#issuecomment-3184996084
X-GitHub-Login: ldare373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now getting the following build error with `nixos-unstable 005433b`
``` 
warning: Git tree '/home/lda/.config/nixos' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/hi399b25qd4vi0ggdll705bwwn5gh7kh-immich-geodata.drv':
         specified: sha256-1ZvFkaNdG5s25YwP5CsblvIFT4rlvNrCBiPNR+lAPTQ=
            got:    sha256-02ADfg5wHT1R3vu6imPP22BbT5Y5315eRGmI0mEryGc=
error: 1 dependencies of derivation '/nix/store/sc198yrhachm26w7x3x57lwdghjd8m88-immich-1.137.3.drv' failed to build
```
Curl shows that some of the wayback machine URLs 301 redirect to different snapshots (maybe the latest one it can find), which might explain why the hash keeps changing.
```
> GET /web/20250812073904/http://download.geonames.org/export/dump HTTP/2
> Host: web.archive.org
...
< HTTP/2 302
...
< location: https://web.archive.org/web/20250702125711/http://download.geonames.org/export/dump
```
```
> GET /web/20250812073904/http://download.geonames.org/export/dump/cities500.zip HTTP/2
> Host: web.archive.org
...
< HTTP/2 200
```
```
> GET /web/20250812073904/http://download.geonames.org/export/dump/admin1CodesASCII.txt HTTP/2
> Host: web.archive.org
...
< HTTP/2 302
...
< x-archive-redirect-reason: found capture at 20250812073925
< location: https://web.archive.org/web/20250812073925/http://download.geonames.org/export/dump/admin1CodesASCII.txt
```
```
> GET /web/20250812073904/http://download.geonames.org/export/dump/admin2Codes.txt HTTP/2
> Host: web.archive.org
...
< HTTP/2 302
...
< location: https://web.archive.org/web/20250524125325/https://download.geonames.org/export/dump/admin2Codes.txt
```
