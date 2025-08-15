From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 07:38:26 +0000
Message-ID: <433904.c3190854389@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3190854389
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433904`
Commit: `f71219bb93866f4006f0459dc7f691a3db595881`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nushell
- nushellPlugins.gstat
- nushellPlugins.polars
- tests.writers.simple.nu

  :white_check_mark: 3 packages built:

- carapace
- nushellPlugins.formats
- nushellPlugins.query

---

Error logs: `x86_64-linux`

nushell
<pre>   Compiling data-encoding v2.9.0
   Compiling simplelog v0.12.2
   Compiling nu-explore v0.106.1 (/build/source/crates/nu-explore)
   Compiling nu-cmd-extra v0.106.1 (/build/source/crates/nu-cmd-extra)
   Compiling nu-std v0.106.1 (/build/source/crates/nu-std)
   Compiling nu-cmd-plugin v0.106.1 (/build/source/crates/nu-cmd-plugin)
   Compiling ctrlc v3.4.5
   Compiling rusqlite v0.31.0
   Compiling reedline v0.41.0
   Compiling nu-cli v0.106.1 (/build/source/crates/nu-cli)
   Compiling nu-command v0.106.1 (/build/source/crates/nu-command)
   Compiling nu-lsp v0.106.1 (/build/source/crates/nu-lsp)

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `nu` (bin "nu")

Caused by:
  process didn't exit successfully: `/nix/store/zwgim97jr6vymiw8j6w41hhxi3760sf0-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name nu --edition=2024 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=s -C lto=thin '--warn=clippy::used_underscore_binding' '--warn=clippy::unchecked_duration_subtraction' --cfg 'feature="default"' --cfg 'feature="plugin"' --cfg 'feature="rustls-tls"' --cfg 'feature="sqlite"' --cfg 'feature="trash-support"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "full", "native-tls", "plugin", "rustls-tls", "sqlite", "stable", "static-link-openssl", "system-clipboard", "trash-support"))' -C metadata=d0771414ff499fae -C extra-filename=-5199adf6d096b0a0 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/kaj8d1zcn149m40s9h0xi0khakibiphz-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern crossterm=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcrossterm-921f48263604e529.rlib --extern ctrlc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libctrlc-5869c7d43a524fb3.rlib --extern dirs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdirs-eaaa819040cbd0d5.rlib --extern log=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog-a767cc55e980241a.rlib --extern miette=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmiette-f9589e6c65693b64.rlib --extern multipart_rs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmultipart_rs-81fd9cf9f34038bc.rlib --extern nix=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnix-d39055e0d42e1edb.rlib --extern nu_cli=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_cli-553807bd9a31f62d.rlib --extern nu_cmd_base=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_cmd_base-be5cf625823c8f71.rlib --extern nu_cmd_extra=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_cmd_extra-720b4c98e456df9f.rlib --extern nu_cmd_lang=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_cmd_lang-3f08b2bbabcd42da.rlib --extern nu_cmd_plugin=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_cmd_plugin-13cef004416985c4.rlib --extern nu_command=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_command-345c7e05f71721c2.rlib --extern nu_engine=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_engine-b17ea6508f550f06.rlib --extern nu_experimental=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_experimental-d4993f37aa6f16e2.rlib --extern nu_explore=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_explore-07aa6ee0e7a1c9dc.rlib --extern nu_lsp=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_lsp-7afc713b5521bb8b.rlib --extern nu_parser=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_parser-08bfeba0c5ff0656.rlib --extern nu_path=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_path-d1ee9dac775b64d7.rlib --extern nu_plugin_engine=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_plugin_engine-792abce47f82a80f.rlib --extern nu_protocol=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_protocol-36e9daabb23220d5.rlib --extern nu_std=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_std-3b1e447e48ef11a5.rlib --extern nu_system=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_system-6723b133fadc979a.rlib --extern nu_utils=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_utils-86745f4c7131f389.rlib --extern reedline=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libreedline-67f0d4d0a2df8ce8.rlib --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-5e4778e731e8ff9d.rlib --extern simplelog=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsimplelog-aa1e779003469969.rlib --extern time=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtime-9855cfb62cf78481.rlib -C target-feature=-crt-static -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libsqlite3-sys-b572647f69aa0a06/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-a29fead3c43d12c1/out` (exit status: 101)</pre>

nushellPlugins.gstat
<pre>   Compiling idna v1.0.3
   Compiling url v2.5.4
   Compiling procfs-core v0.17.0
   Compiling chrono-humanize v0.2.3
   Compiling git2 v0.20.0
   Compiling nu-system v0.106.1 (/build/source/crates/nu-system)
   Compiling nu-protocol v0.106.1 (/build/source/crates/nu-protocol)
   Compiling nu-plugin-protocol v0.106.1 (/build/source/crates/nu-plugin-protocol)
   Compiling nu-engine v0.106.1 (/build/source/crates/nu-engine)
   Compiling nu-plugin-core v0.106.1 (/build/source/crates/nu-plugin-core)
   Compiling nu-plugin v0.106.1 (/build/source/crates/nu-plugin)
   Compiling nu_plugin_gstat v0.106.1 (/build/source/crates/nu_plugin_gstat)

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `nu_plugin_gstat` (bin "nu_plugin_gstat")

Caused by:
  process didn't exit successfully: `/nix/store/zwgim97jr6vymiw8j6w41hhxi3760sf0-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name nu_plugin_gstat --edition=2024 crates/nu_plugin_gstat/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=s -C lto=thin --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values())' -C metadata=8fa30e4f04b6f428 -C extra-filename=-9db2f31050eb4e1b --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/kaj8d1zcn149m40s9h0xi0khakibiphz-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern git2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libgit2-275dd823ea610b30.rlib --extern nu_plugin=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_plugin-956a240748d666c5.rlib --extern nu_protocol=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_protocol-6d7d7c2e56a61525.rlib --extern nu_plugin_gstat=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_plugin_gstat-e8ac612799fc37d5.rlib -C target-feature=-crt-static -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libgit2-sys-77659d64b46ff3a8/out/build -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libssh2-sys-282e30d46dfa5b61/out/build -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libz-sys-df296ef8c8fd9e1b/out/lib -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/libz-sys-df296ef8c8fd9e1b/out/lib -L native=/nix/store/adh72qn1r2c4nflkgkv3sdv7aag0p9z5-openssl-3.4.2/lib` (exit status: 101)</pre>

nushellPlugins.polars
<pre>   Compiling aws-runtime v1.4.3
   Compiling num-rational v0.4.2
   Compiling aws-sdk-sts v1.50.0
   Compiling aws-sdk-sso v1.49.0
   Compiling aws-sdk-ssooidc v1.50.0
   Compiling num v0.4.3
   Compiling aws-config v1.5.10
   Compiling polars-error v0.49.1
   Compiling nu-plugin-protocol v0.106.1 (/build/source/crates/nu-plugin-protocol)
   Compiling nu-plugin-core v0.106.1 (/build/source/crates/nu-plugin-core)
   Compiling nu-engine v0.106.1 (/build/source/crates/nu-engine)
   Compiling nu-plugin v0.106.1 (/build/source/crates/nu-plugin)
   Compiling polars-row v0.49.1
   Compiling polars-parquet v0.49.1
   Compiling polars-json v0.49.1
error: could not compile `polars-core` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name polars_core --edition=2024 /build/nu_plugin_polars-0.106.1-vendor/polars-core-0.49.1/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=s -C linker-plugin-lto '--allow=clippy::collapsible_if' --cfg 'feature="algorithm_group_by"' --cfg 'feature="bigidx"' --cfg 'feature="checked_arithmetic"' --cfg 'feature="chrono"' --cfg 'feature="chrono-tz"' --cfg 'feature="comfy-table"' --cfg 'feature="docs"' --cfg 'feature="dtype-categorical"' --cfg 'feature="dtype-date"' --cfg 'feature="dtype-datetime"' --cfg 'feature="dtype-decimal"' --cfg 'feature="dtype-duration"' --cfg 'feature="dtype-i128"' --cfg 'feature="dtype-i16"' --cfg 'feature="dtype-i8"' --cfg 'feature="dtype-struct"' --cfg 'feature="dtype-time"' --cfg 'feature="dtype-u16"' --cfg 'feature="dtype-u8"' --cfg 'feature="dynamic_group_by"' --cfg 'feature="fmt"' --cfg 'feature="lazy"' --cfg 'feature="object"' --cfg 'feature="partition_by"' --cfg 'feature="rand"' --cfg 'feature="rand_distr"' --cfg 'feature="random"' --cfg 'feature="regex"' --cfg 'feature="reinterpret"' --cfg 'feature="rolling_window"' --cfg 'feature="rows"' --cfg 'feature="serde"' --cfg 'feature="serde-lazy"' --cfg 'feature="serde_json"' --cfg 'feature="strings"' --cfg 'feature="temporal"' --cfg 'feature="timezones"' --cfg 'feature="zip_with"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("algorithm_group_by", "approx_unique", "array_arithmetic", "avx512", "bigidx", "bitwise", "checked_arithmetic", "chrono", "chrono-tz", "comfy-table", "dataframe_arithmetic", "default", "describe", "diagonal_concat", "docs", "docs-selection", "dot_product", "dsl-schema", "dtype-array", "dtype-categorical", "dtype-date", "dtype-datetime", "dtype-decimal", "dtype-duration", "dtype-i128", "dtype-i16", "dtype-i8", "dtype-struct", "dtype-time", "dtype-u16", "dtype-u8", "dynamic_group_by", "fmt", "fmt_no_tty", "group_by_list", "is_first_distinct", "is_last_distinct", "lazy", "list_arithmetic", "ndarray", "nightly", "object", "partition_by", "performant", "product", "python", "rand", "rand_distr", "random", "regex", "reinterpret", "rolling_window", "rolling_window_by", "round_series", "row_hash", "rows", "serde", "serde-lazy", "serde_json", "simd", "strings", "take_opt_iter", "temporal", "timezones", "unique_counts", "zip_with"))' -C metadata=cf69fdddb715ce45 -C extra-filename=-201ce5fda8338ab2 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/kaj8d1zcn149m40s9h0xi0khakibiphz-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-530d221087275099.rmeta --extern boxcar=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libboxcar-a870e57640d28b1c.rmeta --extern bytemuck=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytemuck-fd1c222a501ef000.rmeta --extern chrono=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono-17abbcfec2f0104a.rmeta --extern chrono_tz=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono_tz-f3812655c9ff9814.rmeta --extern comfy_table=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcomfy_table-10f25288b53406da.rmeta --extern either=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libeither-f4e0d07637a3b5df.rmeta --extern hashbrown_old_nightly_hack=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhashbrown-28c478e10c7f1a09.rmeta --extern hashbrown=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhashbrown-72f413ea9991bc14.rmeta --extern indexmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libindexmap-480a7ff4db75a75b.rmeta --extern itoa=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libitoa-9574324681dcf64b.rmeta --extern num_traits=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnum_traits-d8d07972ba09a958.rmeta --extern arrow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_arrow-2273295b707d5a11.rmeta --extern polars_compute=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_compute-599a87c4ff79bbcb.rmeta --extern polars_error=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_error-45ce850b42ef6cf0.rmeta --extern polars_row=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_row-cf0fc8e0b335c0e5.rmeta --extern polars_schema=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_schema-932a02cd95544ace.rmeta --extern polars_utils=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_utils-0f51a9cbe781f8be.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-36e586f668870647.rmeta --extern rand_distr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand_distr-230732dee2f52057.rmeta --extern rayon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librayon-0d9a90201797dfad.rmeta --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-f98e757a2ce932b9.rmeta --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-2ec0fed4fd4f2943.rmeta --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-0eb53dd8dd0ae7d2.rmeta --extern strum_macros=/build/source/target/release/deps/libstrum_macros-67a4961df02e63ae.so --extern uuid=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libuuid-af841261113fbf9e.rmeta --extern xxhash_rust=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxxhash_rust-33df71b3b2a23e64.rmeta --cap-lints allow -C target-feature=-crt-static -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/lz4-sys-19484f787c764360/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-8f97ce46bb602758/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/psm-44e611c4a4ae3c82/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/zstd-sys-2e88c31c50853ed2/out` (signal: 9, SIGKILL: kill)
warning: build failed, waiting for other jobs to finish...</pre>
