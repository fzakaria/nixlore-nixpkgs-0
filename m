From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_BIN_EXE_<name> for integration tests
Date: Tue, 07 Apr 2026 19:56:06 +0000
Message-ID: <502752.rc3047532864@nixpkgs.nixlore.dev>
In-Reply-To: <502752.rc3047261991@nixpkgs.nixlore.dev>
References: <502752@nixpkgs.nixlore.dev> <502752.rc3047261991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502752#discussion_r3047532864
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
> @@ -36,17 +36,18 @@ build_bin() {
>    local crate_name=$1
>    local crate_name_=$(echo $crate_name | tr '-' '_')
>    local main_file=""
> +  local out_dir="${3:-target/bin}"

oh, this is `build_bin`, not `build_lib`; the new callers in `build-crate.nix` pass `target/cargo-bin-exe` as `$3` so the real bins don't collide with the `--test` harnesses in `target/bin/`

`build_bin_test` keeps the default on purpose.
