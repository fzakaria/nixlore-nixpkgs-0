From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 21:23:01 +0000
Message-ID: <463349.rc2547710825@nixpkgs.nixlore.dev>
In-Reply-To: <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2547710825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  preBuild = ''
> +    pushd ${finalAttrs.npmRoot}
> +    npm run build
> +    popd
> +
> +    pushd crates/core
> +    cargo build --release --target=wasm32-wasip1

This fails with
```
error[E0463]: can't find crate for `core`
  |
  = note: the `wasm32-wasip1` target may not be installed
  = help: consider downloading the target with `rustup target add wasm32-wasip1`

For more information about this error, try `rustc --explain E0463`.
```
