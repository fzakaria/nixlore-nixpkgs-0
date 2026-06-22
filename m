From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 13:23:40 +0000
Message-ID: <534075.rc3452534237@nixpkgs.nixlore.dev>
In-Reply-To: <534075.rc3452483479@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.rc3452483479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452534237
X-GitHub-Login: khaneliman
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

https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3449293662 

Just going to be around for this version would rather not keep our 36 on a version with CVE's atm. I didn't add an inline comment about it just because it will fail to apply on the next neovim version bump and then get removed there. I can add a comment if it makes it easier though for the next person to know it can just be ripped out.
