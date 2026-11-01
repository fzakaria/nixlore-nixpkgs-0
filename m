From: "bvcxza" <bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.61.0 -> 3.0.0
Date: Sun, 01 Nov 2026 21:23:17 +0000
Message-ID: <577836.rc4437409621@nixpkgs.nixlore.dev>
In-Reply-To: <577836.rc4432744910@nixpkgs.nixlore.dev>
References: <577836@nixpkgs.nixlore.dev> <577836.rc4432744910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577836#discussion_r4437409621
X-GitHub-Login: bvcxza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd/package.nix b/pkgs/by-name/i2/i2pd/package.nix
> @@ -35,16 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  cmakeFlags = [
> +    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
> +    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
> +    (lib.cmakeBool "WITH_UPNP" upnpSupport)
>    ];
>  
> -  enableParallelBuilding = true;
> +  preConfigure = ''

Done
