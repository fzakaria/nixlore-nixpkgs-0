From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_BIN_EXE_<name> for integration tests
Date: Tue, 07 Apr 2026 19:03:30 +0000
Message-ID: <502752.rc3047261991@nixpkgs.nixlore.dev>
In-Reply-To: <502752.patch.9fd2b8c767a4@nixpkgs.nixlore.dev>
References: <502752@nixpkgs.nixlore.dev> <502752.patch.9fd2b8c767a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502752#discussion_r3047261991
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
> @@ -36,17 +36,18 @@ build_bin() {
>    local crate_name=$1
>    local crate_name_=$(echo $crate_name | tr '-' '_')
>    local main_file=""
> +  local out_dir="${3:-target/bin}"

This looks like a no-op? I don't see any instance of `build_lib` being called with a third argument, and it's not like `build_lib_tests` forwards all its remaining arguments either...
