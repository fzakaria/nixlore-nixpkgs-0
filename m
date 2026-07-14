From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chez-racket: fix eval on unsupported systems
Date: Tue, 14 Jul 2026 16:32:28 +0000
Message-ID: <541203.rc3580858684@nixpkgs.nixlore.dev>
In-Reply-To: <541203.rc3574017256@nixpkgs.nixlore.dev>
References: <541203@nixpkgs.nixlore.dev> <541203.rc3574017256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541203#discussion_r3580858684
X-GitHub-Login: liberodark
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

Hi,

So, we are proceeding with the fix for riscv64 only ? but the other architectures will have to modify this package again.

Best Regards
