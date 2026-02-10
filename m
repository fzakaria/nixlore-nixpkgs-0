From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Tue, 10 Feb 2026 22:53:41 +0000
Message-ID: <477892.c3881163006@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3881163006
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucperkins I copied your work in this PR, and plugged it into my infra, all I had to change was:
```nix
  nativeBuildInputs = [
    pkgs.pkg-config
  ];

  buildInputs = [
    pkgs.fontconfig
    pkgs.openssl
  ];

  doCheck = false;
```
Without `openssl`, something was not building as shown in the previous messages.

Without `check: false`, ParadeDB tests were failing:
```
[tp-stage-1] error: Cannot build '/nix/store/shhz4mpwsz177zzcrmwr6a5x5wcy2j8h-pg_search-0.21.5.drv'.
[tp-stage-1]        Reason: builder failed with exit code 101.
[tp-stage-1]        Output paths:
[tp-stage-1]          /nix/store/vvfci81dhy1m1iv9k8saniviwrl45ysi-pg_search-0.21.5
[tp-stage-1]        Last 25 log lines:
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_float64_to_datum
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_int64_to_datum
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_inet
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_json
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_jsonb
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_text
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_uuid
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_timestamp_to_datum
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_to_datum_nulls
[tp-stage-1]        >     postgres::types_arrow::tests::pg_test_arrow_uint64_to_datum
[tp-stage-1]        >     postgres::utils::tests::pg_xid_precedes_or_equals_test
[tp-stage-1]        >     query::builder::tests::pg_test_query_only_builder
[tp-stage-1]        >     query::builder::tests::pg_test_query_tree_builder
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_base_cases
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_boolean_mixed
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_boolean_must_not
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_boolean_must_only
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_boolean_should_only
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_disjunction_max
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_nested_queries
[tp-stage-1]        >     query::tests::pg_test_is_full_scan_query_wrapper_queries
[tp-stage-1]        >
[tp-stage-1]        > test result: FAILED. 26 passed; 69 failed; 0 ignored; 0 measured; 0 filtered out; finished in 73.27s
[tp-stage-1]        >
[tp-stage-1]        > error: test failed, to rerun pass `-p pg_search --lib`
[tp-stage-1]        For full logs, run:
[tp-stage-1]          nix log /nix/store/shhz4mpwsz177zzcrmwr6a5x5wcy2j8h-pg_search-0.21.5.drv
```
The test failures look exactly the same as what I had observed in the past, and these failures don't interfere at all with actual prod workloads in my case.

Without `fontconfig` yeslogic-fontconfig wasn't building:
```
 thread 'main' panicked at /build/pg_search-0.21.5-vendor/yeslogic-fontconfig-sys-6.0.0/build.rs:8:48:
  called `Result::unwrap()` on an `Err` value: "\npkg-config exited with status code 1\n> PKG_CONFIG_PATH=/nix/store/4vm27ldxmphlgyj3vf1h7dlgvj5hvj0w-openssl-3.6.0-dev/lib/pkgconf>
  stack backtrace:
     0:     0x5555555a31b5 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hf1e71c28b59325ee
     1:     0x5555555ce16f - core::fmt::write::hc4febdda74c454cb
     2:     0x55555558d39f - std::io::Write::write_fmt::h14e155ff7c4fec67
     3:     0x5555555a3053 - std::sys::backtrace::BacktraceLock::print::h3dc3fda8e6e4b039
     4:     0x55555558908e - std::panicking::default_hook::{{closure}}::hbee427eb2f3c4954
     5:     0x555555588f55 - std::panicking::default_hook::h2184c47b4843a9d3
     6:     0x5555555895be - std::panicking::rust_panic_with_hook::h58f026efd20e8c46
     7:     0x5555555a3bca - std::panicking::begin_panic_handler::{{closure}}::h3155368b6f60e02e
     8:     0x5555555a33a9 - std::sys::backtrace::__rust_end_short_backtrace::h94059a4f7b238955
     9:     0x55555558912d - __rustc[8ed47d4163cac052]::rust_begin_unwind
    10:     0x555555562ab0 - core::panicking::panic_fmt::hcbc93d36a8855a76
    11:     0x555555562ed6 - core::result::unwrap_failed::h934814590297f352
    12:     0x555555563239 - build_script_build::main::h5a3e27c8d38df973
    13:     0x555555563083 - core::ops::function::FnOnce::call_once::hcdceca8692f8db94
    14:     0x555555563026 - std::sys::backtrace::__rust_begin_short_backtrace::h03ed1696e5bebb2f
    15:     0x555555563009 - std::rt::lang_start::{{closure}}::h26fdaf2ac1a3a6bf
    16:     0x555555588455 - std::rt::lang_start_internal::h31ff5e63264bf70f
    17:     0x555555562ff1 - std::rt::lang_start::h4ba4bb6fbba23035
    18:     0x5555555632e5 - main
    19:     0x7ffff7c2a4d8 - __libc_start_call_main
    20:     0x7ffff7c2a59b - __libc_start_main_alias_1
    21:     0x555555562f05 - _start
    22:                0x0 - <unknown>
```
After these changes, your derivation built and worked (in queries) both on my Silicon Mac, and a NixOS server that I use as a staging environment.

Full derivation that worked for me:
```
{ pkgs, postgresql }:

let
  # https://github.com/paradedb/paradedb/blob/v0.21.5/Cargo.lock#L3307
  linderaVersion = "1.4.1";
  linderaWebsite = "https://lindera.dev";

  # pg_search's tokenizer uses several language dictionaries used by the Lindera crate
  dictionaries = {
    # https://github.com/lindera/lindera/blob/v1.4.1/lindera-ko-dic/build.rs#L15-L22
    lindera-ko-dic = rec {
      language = "Korean";
      filename = "mecab-ko-dic-2.1.1-20180720.tar.gz";
      source = pkgs.fetchurl {
        url = "${linderaWebsite}/${filename}";
        hash = "sha256-cCztIcYWfp2a68Z0q17lSvWNREOXXylA030FZ8AgWRo=";
      };
    };

    # https://github.com/lindera/lindera/blob/v1.4.1/lindera-cc-cedict/build.rs#L15-L22
    lindera-cc-cedict = rec {
      language = "Chinese";
      filename = "CC-CEDICT-MeCab-0.1.0-20200409.tar.gz";
      source = pkgs.fetchurl {
        url = "${linderaWebsite}/${filename}";
        hash = "sha256-7Tz54+yKgGR/DseD3Ana1DuMytLplPXqtv8TpB0JFsg=";
      };
    };

    # https://github.com/lindera/lindera/blob/v1.4.1/lindera-ipadic/build.rs#L15-L22
    lindera-ipadic = rec {
      language = "Japanese";
      filename = "mecab-ipadic-2.7.0-20250920.tar.gz";
      source = pkgs.fetchurl {
        url = "${linderaWebsite}/${filename}";
        hash = "sha256-p7qfZF/+cJTlauHEqB0QDfj7seKLvheSYi6XKOFi2z0=";
      };
    };
  };
in
pkgs.buildPgrxExtension (finalAttrs: {
  pname = "pg_search";
  version = "0.21.5";

  src = pkgs.fetchFromGitHub {
    owner = "paradedb";
    repo = "paradedb";
    tag = "v${finalAttrs.version}";
    hash = "sha256-H0w2r9qCC23y2mHQ6+cWarRBtttFnxNj/SCakDr3BIY=";
  };

  cargoHash = "sha256-jgWIOu2sw/i2c1EPbvZygJ92cCpBV57K7pXvPA+rjKo=";

  inherit postgresql;

  # Lindera dictionaries are copied to a temporary directory and the
  # LINDERA_CACHE environment variable prevents the build.rs files in
  # the Lindera crates from downloading their dictionary from an
  # external URL, which doesn't work in the Nix sandbox
  preConfigure = ''
    export LINDERA_CACHE=$TMPDIR/lindera-cache
    mkdir -p $LINDERA_CACHE/${linderaVersion}

    ${pkgs.lib.concatMapStringsSep "\n" (dict: ''
      echo "Copying ${dict.language} dictionary to Lindera cache"
      cp ${dict.source} $LINDERA_CACHE/${linderaVersion}/${dict.filename}
    '') (pkgs.lib.attrValues dictionaries)}

    echo "Lindera cache prepared at $LINDERA_CACHE"
  '';

  nativeBuildInputs = [
    pkgs.pkg-config
  ];

  buildInputs = [
    pkgs.fontconfig
    pkgs.openssl
  ];

  # https://github.com/paradedb/paradedb/blob/v0.21.5/Cargo.toml#L38-L39
  cargo-pgrx = pkgs.cargo-pgrx_0_16_0;

  # https://github.com/paradedb/paradedb/tree/v0.21.5/pg_search
  cargoPgrxFlags = [
    "--package"
    "pg_search"
  ];

  doCheck = false;

  passthru.updateScript = pkgs.nix-update-script { };

  meta = {
    description = "Transactional Elasticsearch alternative as a PostgreSQL extension";
    homepage = "https://paradedb.com";
    changelog = "https://github.com/paradedb/paradedb/releases/tag/${finalAttrs.version}";
    license = pkgs.lib.licenses.agpl3Only;
    maintainers = [ pkgs.lib.maintainers.lucperkins ];
    # https://github.com/paradedb/paradedb/blob/v0.21.5/pg_search/Cargo.toml#L14-L18
    broken = pkgs.lib.versionOlder postgresql.version "14";
    platforms = postgresql.meta.platforms;
  };
})
```
