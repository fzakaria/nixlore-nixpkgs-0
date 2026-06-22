From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Mon, 22 Jun 2026 13:17:36 +0000
Message-ID: <534075.rc3452493359@nixpkgs.nixlore.dev>
In-Reply-To: <534075.patch.a4ad2cc8d6fe@nixpkgs.nixlore.dev>
References: <534075@nixpkgs.nixlore.dev> <534075.patch.a4ad2cc8d6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075#discussion_r3452493359
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -196,6 +221,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
>    doCheck = false;
>  
> +  # CMake builds libtree-sitter with wasm support; cargo still builds the CLI.
> +  ${if wasmSupport then "configurePhase" else null} = ''
> +    cmakeConfigurePhase
> +    cd ..
> +  '';

issue: missing pre/post hooks.

```suggestion
  ${if wasmSupport then "configurePhase" else null} = ''
    runHook preConfigure
    
    cmakeConfigurePhase
    cd ..
    
    runHook postConfigure
  '';
```
