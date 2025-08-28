From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{20,21}.libclc: reenable
Date: Thu, 28 Aug 2025 19:21:32 +0000
Message-ID: <436446.rc2308330028@nixpkgs.nixlore.dev>
In-Reply-To: <436446.patch.39bd105c5f29@nixpkgs.nixlore.dev>
References: <436446@nixpkgs.nixlore.dev> <436446.patch.39bd105c5f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436446#discussion_r2308330028
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libclc/default.nix b/pkgs/development/compilers/llvm/common/libclc/default.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ninja
>      python3
>    ]
> -  ++ lib.optional (lib.versionAtLeast release_version "19") [
> +  ++ lib.optionals (lib.versionAtLeast release_version "19") [
>      clang-only

This seemed like a typo to me, it caused `buildInputs` to eval as `[..., [...]]`. Kinda surprised that `mkDerivation` didn't complain about that
