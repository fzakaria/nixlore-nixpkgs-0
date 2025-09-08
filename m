From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix wasm bins with hyphenated names
Date: Mon, 08 Sep 2025 12:13:14 +0000
Message-ID: <437229.rc2330057073@nixpkgs.nixlore.dev>
In-Reply-To: <437229.rc2329846266@nixpkgs.nixlore.dev>
References: <437229@nixpkgs.nixlore.dev> <437229.rc2329846266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437229#discussion_r2330057073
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

I'd guess two or three special cases aside from the general case, but that depends on how ugly a robust implementation of generalised suffix stripping has to be (and I never want to under-estimate how ugly shell can get). The PR as-is strikes me as much easier to tell that it's correct than a more generalised solution involving regexes or magic characters in variable expansions.

The other concern I'd have is that there'd be the potential for unwanted behaviour changes if we're unconditionally stripping suffices. If Windows is the motivating example for generalising, for example, then I'd first want to know if building on Windows is broken (or even reasonable to attempt in the first place?) for fear of accidentally breaking it in the process.

So, I definitely think a single special case is better here than immediately trying to cover all cases at once when we don't even know what they are due to this being an under-documented implementation detail of rustc, especially given the possibility that this is going to be the only special case buildRustCrate ever has to care about. If that changes, the code can always change.
