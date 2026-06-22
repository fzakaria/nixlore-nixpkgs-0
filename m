From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 00:25:26 +0000
Message-ID: <534075.rc3449293662@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.aade615d9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3449293662
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -202,13 +214,20 @@ stdenv.mkDerivation (
> [...]
> -    '';
> +    postPatch =
> +      lib.optionalString wasmSupport ''
> +        substituteInPlace src/nvim/CMakeLists.txt \
> +          --replace-fail \
> +            'find_package(Wasmtime 36.0.6 EXACT REQUIRED)' \
> +            'find_package(Wasmtime REQUIRED)'
> +      ''

Won't be needed after next neovim version https://github.com/neovim/neovim/pull/40166
