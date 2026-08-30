From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tetrio-plus: 0.27.7 -> 0.28.1, update tpsecore wasm source, tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Sun, 30 Aug 2026 02:39:44 +0000
Message-ID: <557179.rc3888279867@nixpkgs.nixlore.dev>
In-Reply-To: <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev> <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179#discussion_r3888279867
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
> @@ -18,31 +16,33 @@ rustPlatform.buildRustPackage {
> [...]
>    ];
>  
>    buildPhase = ''
>      runHook preBuild
>  
> -    HOME=$(mktemp -d) wasm-pack build --target web --release
> +    HOME=$(mktemp -d) cargo build --profile release \
> +    --target wasm32-unknown-unknown --features wasm_rendering

```suggestion
    cargo build --profile release \
      --target wasm32-unknown-unknown --features wasm_rendering
```
