From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libloot: 0.25.5 -> 0.29.6; limo: unbreak with newer libloot
Date: Sat, 17 Oct 2026 22:12:20 +0000
Message-ID: <575387.rc4304723763@nixpkgs.nixlore.dev>
In-Reply-To: <575387.rc4304644214@nixpkgs.nixlore.dev>
References: <575387@nixpkgs.nixlore.dev> <575387.rc4304644214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575387#discussion_r4304723763
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -63,142 +52,46 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  preConfigure = ''
> +    cd cpp
> +  '';
> +
>    postConfigure = lib.optionalString finalAttrs.finalPackage.doCheck ''
>      cp -r --no-preserve=all ${finalAttrs.passthru.testing-plugins} ../testing-plugins

Actually, I just spotted that `testing-plugins` is only used when `doCheck=true`. So having it in passthru does make sense, as `doCheck=false` users shouldn't need it in their build closure. My mistake!
