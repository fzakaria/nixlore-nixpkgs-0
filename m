From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{18,19,20,21,22}.llvm: backport Mach-O `strip` fix
Date: Sun, 11 Oct 2026 00:46:23 +0000
Message-ID: <567431.rc4239758621@nixpkgs.nixlore.dev>
In-Reply-To: <567431.rc4239268165@nixpkgs.nixlore.dev>
References: <567431@nixpkgs.nixlore.dev> <567431.rc4239268165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567431#discussion_r4239758621
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -282,6 +282,12 @@ stdenv.mkDerivation (
>          # a new arm64 subtype that gives more pointer authentication machinery.
>          # Vendored backport of the patch for LLVM 23
>          (getVersionFile "llvm/backport-minimal-arm64e_x1-support.patch")
> +      ]
> +      ++ lib.optionals (lib.versionOlder release_version "23") [
> +        # macOS 27 requires the string pool to be pointer-aligned when dylibs are linked against the 27.0 SDK.
> +        # While ld64 does align them correctly, they are misaligned by LLVM’s `strip`.
> +        # See: https://github.com/llvm/llvm-project/issues/203678

Tests are dropped. I confirmed they applied to LLVM 21, but that was it. I’ll be doing a full bootstrap tomorrow once I rebase on staging.
