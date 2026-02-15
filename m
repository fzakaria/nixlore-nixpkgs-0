From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_22.llvm: skip empty environment test on darwin
Date: Sun, 15 Feb 2026 18:31:58 +0000
Message-ID: <487407.rc2809797165@nixpkgs.nixlore.dev>
In-Reply-To: <487407.rc2807552753@nixpkgs.nixlore.dev>
References: <487407@nixpkgs.nixlore.dev> <487407.rc2807552753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487407#discussion_r2809797165
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -426,10 +426,23 @@ stdenv.mkDerivation (
> [...]
> -      LDFLAGS = "-Wl,--build-id=sha1";
> -    };
> +    env =
> +      # E.g. Mesa uses the build-id as a cache key (see #93946):
> +      lib.optionalAttrs (enableSharedLibraries && !stdenv.hostPlatform.isDarwin) {
> +        LDFLAGS = "-Wl,--build-id=sha1";
> +      }
> +      // lib.optionalAttrs (lib.versionAtLeast release_version "22" && stdenv.hostPlatform.isDarwin) {

Indeed, I mainly went for the version gate to avoid invalidating the darwin stdenv, but I can remove it and rebase to staging.
