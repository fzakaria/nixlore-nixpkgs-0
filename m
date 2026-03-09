From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Mon, 09 Mar 2026 04:13:30 +0000
Message-ID: <497549.c4020981941@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4020981941
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Problem introduced by [madler/zlib@7e6f078](https://github.com/madler/zlib/commit/7e6f0784cc0c33e8d5fcb368248168c6656f73c8) via [#491464](https://github.com/NixOS/nixpkgs/pull/491464)
> 
> [tdesktop (submodule) patch](https://gist.github.com/half-duplex/d95e4fda535fb72ad0246ccfbe55cb23/raw/410dc924a317d391226c338ab75fcd1a9aaaf91b/tdesktop-minizip-include.patch)
> 
> Overlay to fix the build for now:
> 
> nixpkgs.overlays = [
>   (_: prev: {
>     telegram-desktop = prev.telegram-desktop.overrideAttrs (prevAttrs: {
>       unwrapped = prevAttrs.unwrapped.overrideAttrs {
>         patches = (prevAttrs.unwrapped.patches or []) ++ [
>           # https://github.com/NixOS/nixpkgs/issues/497549
>           (prev.pkgs.fetchpatch {
>             url = "https://gist.github.com/half-duplex/d95e4fda535fb72ad0246ccfbe55cb23/raw/410dc924a317d391226c338ab75fcd1a9aaaf91b/tdesktop-minizip-include.patch";
>             hash = "sha256-lvEE5ZGmOjulZCg/rgrvAOTjUpJsAOcga+sAzr8FtYA=";
>           })
>         ];
>       };
>     });
>   })
> ];

Confirmed same build error as @denballakh 

Confirmed this overlay fixes the build.
