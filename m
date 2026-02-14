From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_22.llvm: skip empty environment test on darwin
Date: Sat, 14 Feb 2026 14:46:05 +0000
Message-ID: <487407.rc2807552753@nixpkgs.nixlore.dev>
In-Reply-To: <487407.patch.98f82554c81a@nixpkgs.nixlore.dev>
References: <487407@nixpkgs.nixlore.dev> <487407.patch.98f82554c81a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487407#discussion_r2807552753
X-GitHub-Login: alyssais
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

This would work, right, and be simpler?

```suggestion
      // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
```
