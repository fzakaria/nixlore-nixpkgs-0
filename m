From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 12:38:49 +0000
Message-ID: <534075.rc3452247211@nixpkgs.nixlore.dev>
In-Reply-To: <534075.rc3450390183@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.rc3450390183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452247211
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -236,4 +261,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        amaanq
>      ];
>    };
> +  # CMake builds libtree-sitter with wasm support; cargo still builds the CLI.
> +  ${if wasmSupport then "configurePhase" else null} = ''
> +    cmakeConfigurePhase
> +    cd ..

Done, moved it above `passthru` / `meta`.
