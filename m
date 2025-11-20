From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 20:30:24 +0000
Message-ID: <463349.rc2547582016@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2545331874@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2545331874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2547582016
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -194,12 +194,15 @@ stdenv.mkDerivation (finalAttrs: {
>        -o -name '*.target.mk' \
>      \) -exec rm -r {} +
>  
> -    mkdir -p "$packageOut/build"
> +    mkdir -p "$packageOut/build/corePlugin"
> +    cp plugins/manifest.json "$packageOut/build/corePlugin"

Right now extism-js fails to build with
```
error: couldn't read `/build/source/target/x86_64-unknown-linux-gnu/release/build/js-pdk-cli-4023f909fb8eb408/out/engine.wasm`: No such file or directory (os error 2)
  --> crates/cli/src/main.rs:18:21
   |
18 | const CORE: &[u8] = include_bytes!(concat!(env!("OUT_DIR"), "/engine.wasm"));
   |                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: could not compile `js-pdk-cli` (bin "extism-js") due to 1 previous error
```
I should be able to [specify `$EXTISM_ENGINE_PATH`](https://github.com/extism/js-pdk/blob/v1.5.1/crates/cli/build.rs#L26) but I'm honestly not sure where and how to obtain that file `engine.wasm`.
