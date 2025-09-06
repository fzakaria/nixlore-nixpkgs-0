From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 09:54:23 +0000
Message-ID: <440273.rc2326748086@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326748086
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
> @@ -67,23 +61,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ++ devExtraCmakeFlags;
>  
> -  postPatch = lib.optionalString (lib.versionOlder release_version "14") ''
> -    substituteInPlace MachO/CMakeLists.txt --replace-fail \
> -      '(''${LLVM_MAIN_SRC_DIR}/' '(../'
> -  '';
> +  # TODO: Remove on `staging`.
> +  postPatch = "";

Why can't we just put this through staging?  Aiming for 0-rebuild assurance?
