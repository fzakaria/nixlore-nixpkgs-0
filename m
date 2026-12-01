From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Tue, 01 Dec 2026 09:02:20 +0000
Message-ID: <595493.rc4751571164@nixpkgs.nixlore.dev>
In-Reply-To: <595493.rc4751030149@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev> <595493.rc4751030149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493#discussion_r4751571164
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -119,6 +120,14 @@ lib.extendMkDerivation {
> [...]
> +
> +        # pgrx >= 0.20 refuses to build with stdenv's -frandom-seed
> +        read -ra bindgenArgs <<< "$BINDGEN_EXTRA_CLANG_ARGS"
> +        BINDGEN_EXTRA_CLANG_ARGS=
> +        for arg in "''${bindgenArgs[@]}"; do
> +          [[ $arg == -frandom-seed=* ]] || BINDGEN_EXTRA_CLANG_ARGS+="$arg "
> +        done
> +        export BINDGEN_EXTRA_CLANG_ARGS

opened a PR upstream
