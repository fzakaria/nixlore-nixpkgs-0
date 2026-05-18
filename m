From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Mon, 18 May 2026 04:37:51 +0000
Message-ID: <520706.rc3256377171@nixpkgs.nixlore.dev>
In-Reply-To: <520706.rc3254372392@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.rc3254372392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3256377171
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -88,6 +89,10 @@ postgresqlBuildExtension (finalAttrs: {
>        "PG_CONFIG=${postgresql.pg_config}/bin/pg_config"
>        "DUCKDB_VERSION=v${finalAttrs.duckdbVersionFull}"
>        "EXTENSION_CONFIGS=${httpfsCmake};../pg_duckdb_extensions.cmake"
> +    ]
> +    # Needed to build httpfs extension on Darwin
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "LDFLAGS_SL=-Wl,-undefined,dynamic_lookup"
>      ];

> This requires more of an explanation than just "needed to build httpfs". Why is this happening and why is this the correct solution?
> 
> I also found [duckdb/pg_duckdb#943](https://github.com/duckdb/pg_duckdb/issues/943), which seems like it could be related. So maybe that's a better fix.

An explanation of the issue and the two fixes

PGXS linking of `pg_duckdb.dylib` failed on darwin-aarch64 with 63 undefined OpenSSL symbols (`SSL_*`, `EVP_*`, `X509_*`, …) from `libduckdb_bundle.a` - specifically from `httpfs_httplib_client.cpp.o` and DuckDB's `crypto.cpp.o`.

Why this happens. duckdb-httpfs prefers to use vcpkg to build its OpenSSL/curl dependencies (see [duckdb-httpfs/README.md](https://github.com/duckdb/duckdb-httpfs/blob/main/README.md)). In DuckDB's CI, vcpkg builds them statically and folds the resulting `.a`s into `libduckdb_bundle.a`. On Nix, vcpkg isn't used: `find_package(OpenSSL)` and `find_package(CURL)` pick up dynamic libraries from buildInputs instead. The upstream pg_duckdb Makefile, in turn, is missing -lssl/-lcrypto (only `-lcurl` is in `PG_DUCKDB_LINK_FLAGS`), so libssl/libcrypto symbols can't be resolved at link time.

Previously this derivation worked around this by passing `-Wl,-undefined,dynamic_lookup` via `makeFlags`, telling the macOS linker to skip the unresolved-symbol check and defer to flat-namespace lookup at load time. This wasn't a hack: nixpkgs builds postgres `--with-openssl`, so libssl/libcrypto are already mapped into the process when pg_duckdb is `dlopen`'d, and the dangling symbols resolve against them. It worked at runtime, but disabled all build-time symbol checking globally.

Now we patch `-lssl -lcrypto` directly into `PG_DUCKDB_LINK_FLAGS` via `substituteInPlace`, restoring full link-time verification.

Why patch: GNU make's CLI precedence makes both env vars unusable (upstream uses no override):
- `PG_DUCKDB_LINK_FLAGS` is built up inside the `pg_duckdb/Makefile` with `=` and two `+=`; a CLI override silently drops the whole list, including `$(FULL_DUCKDB_LIB)`, `-lcurl`, `rpath`, `-lstdc++`, `-llz4`.
- `SHLIB_LINK` only gets a `+=` from pg_duckdb; a CLI override drops that append.
- `LDFLAGS`/`LDFLAGS_SL` are safe (pg_duckdb doesn't touch them; that's what carried `-undefined,dynamic_lookup`), but on macOS the position of `-l` flags relative to `libduckdb_bundle.a` matters, and PGXS's placement of `LDFLAGS` vs `SHLIB_LINK` is PG-version-dependent.

Patching puts `-lssl -lcrypto` in the same `+=` group as `-lstdc++ -llz4`, immediately after `libduckdb_bundle.a`.
