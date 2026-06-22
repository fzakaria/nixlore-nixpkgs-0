From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 13:16:00 +0000
Message-ID: <534075.rc3452483479@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452483479
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -202,13 +214,20 @@ stdenv.mkDerivation (
> [...]
> -      sed -i src/nvim/po/CMakeLists.txt \
> -        -e "s|\$<TARGET_FILE:nvim|\${stdenv.hostPlatform.emulator buildPackages} &|g"
> -    '';
> +    postPatch =
> +      lib.optionalString wasmSupport ''
> +        substituteInPlace src/nvim/CMakeLists.txt \
> +          --replace-fail \
> +            'find_package(Wasmtime 36.0.6 EXACT REQUIRED)' \

I am not knowledgeable in the area but I have a hinch that this could be very version-aware, can we override wasm to be the neovim version instead ?
