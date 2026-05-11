From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: pass result of lib.systems.equals around rather than recomputing
Date: Mon, 11 May 2026 15:23:52 +0000
Message-ID: <516034.rc3220080194@nixpkgs.nixlore.dev>
In-Reply-To: <516034.patch.5f7ff1085a59@nixpkgs.nixlore.dev>
References: <516034@nixpkgs.nixlore.dev> <516034.patch.5f7ff1085a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516034#discussion_r3220080194
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -36,10 +38,7 @@ let
>    # aarch64-darwin, as it breaks building a foreign one:
>    # https://github.com/iains/gcc-12-branch/issues/18
>    canApplyIainsDarwinPatches =
> -    stdenv.hostPlatform.isDarwin
> -    && stdenv.hostPlatform.isAarch64
> -    && (lib.systems.equals buildPlatform hostPlatform)
> -    && (lib.systems.equals hostPlatform targetPlatform);
> +    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && buildIsHost && hostIsTarget;

This is actually no longer necessary. I’ll see if I can dig up my old patch dropping this condition.
