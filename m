From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix wasm bins with hyphenated names
Date: Mon, 08 Sep 2025 11:50:02 +0000
Message-ID: <437229.rc2330006231@nixpkgs.nixlore.dev>
In-Reply-To: <437229.rc2329846266@nixpkgs.nixlore.dev>
References: <437229@nixpkgs.nixlore.dev> <437229.rc2329846266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437229#discussion_r2330006231
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
> @@ -60,7 +60,11 @@ build_bin() {
> [...]
>  
>    if [ "$crate_name_" != "$crate_name" ]; then
> -    mv target/bin/$crate_name_ target/bin/$crate_name
> +    if [ -f "target/bin/$crate_name_.wasm" ]; then
> +      mv target/bin/$crate_name_.wasm target/bin/$crate_name.wasm
> +    else
> +      mv target/bin/$crate_name_ target/bin/$crate_name
> +    fi

Yes, agreed that that's undesirable. I mean that, if that becomes an issue, the code can be generalised, but this is the only special case that anyone has bumped in to and cared enough to try and fix, so I don't think a fully-general solution would pull its weight (especially considering that rustc's behaviour around output binary names is under-documented and I don't want to assume too much about it).
