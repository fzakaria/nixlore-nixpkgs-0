From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 20:56:00 +0000
Message-ID: <463349.rc2547646200@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2545331874@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2545331874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2547646200
X-GitHub-Login: diogotcorreia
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

First challenge is to figure out how to get a compiler that can target `wasm32-wasip1`.

Not sure if it is a problem or not, but this should probably be renamed to `wasm32-wasip1` like [upstream did in March 2024](https://doc.rust-lang.org/nightly/rustc/platform-support/wasm32-wasip1.html): https://github.com/NixOS/nixpkgs/blob/5d31e6168bbc5411f9cc2dde4b2843b1954b2e88/pkgs/development/compilers/rust/binary.nix#L123
