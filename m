From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chez-racket: fix eval on unsupported systems
Date: Mon, 13 Jul 2026 20:43:16 +0000
Message-ID: <541203.rc3574017256@nixpkgs.nixlore.dev>
In-Reply-To: <541203.patch.93d36b4ae1af@nixpkgs.nixlore.dev>
References: <541203@nixpkgs.nixlore.dev> <541203.patch.93d36b4ae1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541203#discussion_r3574017256
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chez-racket/shared.nix b/pkgs/by-name/ch/chez-racket/shared.nix
> @@ -56,7 +56,9 @@ stdenv.mkDerivation (
>        homepage = "https://github.com/racket/ChezScheme";
>        license = lib.licenses.asl20;
>        maintainers = [ ];
> -      platforms = lib.platforms.unix;
> +      platforms = lib.intersectLists lib.platforms.unix (
> +        lib.platforms.x86 ++ lib.platforms.aarch64 ++ lib.platforms.arm ++ lib.platforms.power
> +      );

I'd prefer `badPlatforms = lib.platforms.riscv;` if this is what was the motivation.
