From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 08:12:41 +0000
Message-ID: <433904.c3190908539@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3190908539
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
<pre>    plugins::stream::seq_big_stream
    plugins::stream::seq_describe_no_collect_succeeds_without_error
    plugins::stream::seq_produces_stream
    plugins::stream::seq_stream_collects_to_correct_list
    plugins::stream::sum_accepts_list_of_float
    plugins::stream::sum_accepts_list_of_int
    plugins::stream::sum_accepts_stream_of_float
    plugins::stream::sum_accepts_stream_of_int
    plugins::stream::sum_big_stream
    plugins::stress_internals::test_exit_before_hello_stdio
    plugins::stress_internals::test_exit_early_local_socket
    plugins::stress_internals::test_exit_early_stdio
    plugins::stress_internals::test_failing_local_socket_fallback
    plugins::stress_internals::test_local_socket
    plugins::stress_internals::test_stdio
    plugins::stress_internals::test_wrong_version

test result: FAILED. 1377 passed; 103 failed; 25 ignored; 0 measured; 4 filtered out; finished in 85.04s

error: test failed, to rerun pass `--test main`</pre>

nushellPlugins.gstat
<pre>   Compiling nu-utils v0.106.1 (/build/source/crates/nu-utils)
   Compiling idna_adapter v1.2.0
   Compiling procfs-core v0.17.0
   Compiling chrono-humanize v0.2.3
   Compiling idna v1.0.3
   Compiling url v2.5.4
   Compiling git2 v0.20.0
   Compiling nu-system v0.106.1 (/build/source/crates/nu-system)
   Compiling nu-protocol v0.106.1 (/build/source/crates/nu-protocol)
   Compiling nu-plugin-protocol v0.106.1 (/build/source/crates/nu-plugin-protocol)
   Compiling nu-engine v0.106.1 (/build/source/crates/nu-engine)

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `nu-protocol` (lib)

Caused by:
  process didn't exit successfully: `/nix/store/zwgim97jr6vymiw8j6w41hhxi3760sf0-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name nu_protocol --edition=2024 crates/nu-protocol/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=s -C linker-plugin-lto '--warn=clippy::used_underscore_binding' '--warn=clippy::unchecked_duration_subtraction' --cfg 'feature="brotli"' --cfg 'feature="default"' --cfg 'feature="os"' --cfg 'feature="os_pipe"' --cfg 'feature="plugin"' --cfg 'feature="rmp-serde"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("brotli", "default", "os", "os_pipe", "plugin", "rmp-serde"))' -C metadata=c1d651333a5c1386 -C extra-filename=-6d7d7c2e56a61525 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/kaj8d1zcn149m40s9h0xi0khakibiphz-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern brotli=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbrotli-270dd7ba32d51e3a.rmeta --extern bytes=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytes-fb393cef65ed0162.rmeta --extern chrono=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono-1a98e5c4dd717d7a.rmeta --extern chrono_humanize=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono_humanize-413569adfc883059.rmeta --extern dirs=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdirs-eaaa819040cbd0d5.rmeta --extern fancy_regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfancy_regex-83d18bb0779de5b3.rmeta --extern heck=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libheck-27ddd735474f6e69.rmeta --extern indexmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libindexmap-2742bf949d8225dc.rmeta --extern log=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog-247cde888864e5a1.rmeta --extern lru=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblru-efbb2fc67a74fb9c.rmeta --extern memchr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmemchr-f5b87a169e147b87.rmeta --extern miette=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libmiette-08ebfa1bd89082eb.rmeta --extern nix=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnix-e43d611f2195342f.rmeta --extern nu_derive_value=/build/source/target/release/deps/libnu_derive_value-6493e69ad07d2208.so --extern nu_experimental=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_experimental-d4993f37aa6f16e2.rmeta --extern nu_glob=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_glob-ca2d9736862f87a3.rmeta --extern nu_path=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_path-d1ee9dac775b64d7.rmeta --extern nu_system=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_system-1561cb507fc937f8.rmeta --extern nu_utils=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnu_utils-35c1d2a0d8b80bae.rmeta --extern num_format=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnum_format-da7ede7361a96d0a.rmeta --extern os_pipe=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libos_pipe-5ee3586a33a76625.rmeta --extern rmp_serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librmp_serde-ef59882c1a145619.rmeta --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-7581f55368131025.rmeta --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-83af3a44a83e6b19.rmeta --extern strum=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libstrum-ce2665e9280ff222.rmeta --extern strum_macros=/build/source/target/release/deps/libstrum_macros-816711b82824a73f.so --extern thiserror=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libthiserror-ef33c245ae25a36f.rmeta --extern typetag=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtypetag-9803e9645adce2a6.rmeta --extern web_time=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libweb_time-2d764db20840ccb7.rmeta -C target-feature=-crt-static` (exit status: 101)
warning: build failed, waiting for other jobs to finish...</pre>

nushellPlugins.polars
<pre>   Compiling sqlparser v0.53.0
   Compiling aws-sdk-sso v1.49.0
   Compiling aws-sdk-sts v1.50.0
   Compiling aws-sdk-ssooidc v1.50.0
   Compiling num-rational v0.4.2
   Compiling num v0.4.3
   Compiling polars-error v0.49.1
   Compiling aws-config v1.5.10
   Compiling nu-plugin-protocol v0.106.1 (/build/source/crates/nu-plugin-protocol)
   Compiling nu-engine v0.106.1 (/build/source/crates/nu-engine)
   Compiling nu-plugin-core v0.106.1 (/build/source/crates/nu-plugin-core)
   Compiling nu-plugin v0.106.1 (/build/source/crates/nu-plugin)
   Compiling polars-row v0.49.1
   Compiling polars-parquet v0.49.1
   Compiling polars-json v0.49.1
error: could not compile `polars-core` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name polars_core --edition=2024 /build/nu_plugin_polars-0.106.1-vendor/polars-core-0.49.1/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=s -C linker-plugin-lto '--allow=clippy::collapsible_if' --cfg 'feature="algorithm_group_by"' --cfg 'feature="bigidx"' --cfg 'feature="checked_arithmetic"' --cfg 'feature="chrono"' --cfg 'feature="chrono-tz"' --cfg 'feature="comfy-table"' --cfg 'feature="docs"' --cfg 'feature="dtype-categorical"' --cfg 'feature="dtype-date"' --cfg 'feature="dtype-datetime"' --cfg 'feature="dtype-decimal"' --cfg 'feature="dtype-duration"' --cfg 'feature="dtype-i128"' --cfg 'feature="dtype-i16"' --cfg 'feature="dtype-i8"' --cfg 'feature="dtype-struct"' --cfg 'feature="dtype-time"' --cfg 'feature="dtype-u16"' --cfg 'feature="dtype-u8"' --cfg 'feature="dynamic_group_by"' --cfg 'feature="fmt"' --cfg 'feature="lazy"' --cfg 'feature="object"' --cfg 'feature="partition_by"' --cfg 'feature="rand"' --cfg 'feature="rand_distr"' --cfg 'feature="random"' --cfg 'feature="regex"' --cfg 'feature="reinterpret"' --cfg 'feature="rolling_window"' --cfg 'feature="rows"' --cfg 'feature="serde"' --cfg 'feature="serde-lazy"' --cfg 'feature="serde_json"' --cfg 'feature="strings"' --cfg 'feature="temporal"' --cfg 'feature="timezones"' --cfg 'feature="zip_with"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("algorithm_group_by", "approx_unique", "array_arithmetic", "avx512", "bigidx", "bitwise", "checked_arithmetic", "chrono", "chrono-tz", "comfy-table", "dataframe_arithmetic", "default", "describe", "diagonal_concat", "docs", "docs-selection", "dot_product", "dsl-schema", "dtype-array", "dtype-categorical", "dtype-date", "dtype-datetime", "dtype-decimal", "dtype-duration", "dtype-i128", "dtype-i16", "dtype-i8", "dtype-struct", "dtype-time", "dtype-u16", "dtype-u8", "dynamic_group_by", "fmt", "fmt_no_tty", "group_by_list", "is_first_distinct", "is_last_distinct", "lazy", "list_arithmetic", "ndarray", "nightly", "object", "partition_by", "performant", "product", "python", "rand", "rand_distr", "random", "regex", "reinterpret", "rolling_window", "rolling_window_by", "round_series", "row_hash", "rows", "serde", "serde-lazy", "serde_json", "simd", "strings", "take_opt_iter", "temporal", "timezones", "unique_counts", "zip_with"))' -C metadata=cf69fdddb715ce45 -C extra-filename=-201ce5fda8338ab2 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/kaj8d1zcn149m40s9h0xi0khakibiphz-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern bitflags=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbitflags-530d221087275099.rmeta --extern boxcar=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libboxcar-a870e57640d28b1c.rmeta --extern bytemuck=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytemuck-fd1c222a501ef000.rmeta --extern chrono=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono-17abbcfec2f0104a.rmeta --extern chrono_tz=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono_tz-f3812655c9ff9814.rmeta --extern comfy_table=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcomfy_table-10f25288b53406da.rmeta --extern either=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libeither-f4e0d07637a3b5df.rmeta --extern hashbrown_old_nightly_hack=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhashbrown-28c478e10c7f1a09.rmeta --extern hashbrown=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libhashbrown-72f413ea9991bc14.rmeta --extern indexmap=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libindexmap-480a7ff4db75a75b.rmeta --extern itoa=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libitoa-9574324681dcf64b.rmeta --extern num_traits=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libnum_traits-d8d07972ba09a958.rmeta --extern arrow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_arrow-2273295b707d5a11.rmeta --extern polars_compute=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_compute-599a87c4ff79bbcb.rmeta --extern polars_error=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_error-45ce850b42ef6cf0.rmeta --extern polars_row=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_row-cf0fc8e0b335c0e5.rmeta --extern polars_schema=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_schema-932a02cd95544ace.rmeta --extern polars_utils=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpolars_utils-0f51a9cbe781f8be.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-36e586f668870647.rmeta --extern rand_distr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand_distr-230732dee2f52057.rmeta --extern rayon=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librayon-0d9a90201797dfad.rmeta --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-f98e757a2ce932b9.rmeta --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-2ec0fed4fd4f2943.rmeta --extern serde_json=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde_json-0eb53dd8dd0ae7d2.rmeta --extern strum_macros=/build/source/target/release/deps/libstrum_macros-67a4961df02e63ae.so --extern uuid=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libuuid-af841261113fbf9e.rmeta --extern xxhash_rust=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxxhash_rust-33df71b3b2a23e64.rmeta --cap-lints allow -C target-feature=-crt-static -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/lz4-sys-19484f787c764360/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-8f97ce46bb602758/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/psm-44e611c4a4ae3c82/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/zstd-sys-2e88c31c50853ed2/out` (signal: 9, SIGKILL: kill)
warning: build failed, waiting for other jobs to finish...</pre>
