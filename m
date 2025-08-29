From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.4 -> 2.4.5
Date: Fri, 29 Aug 2025 20:06:15 +0000
Message-ID: <438315.c3238128484@nixpkgs.nixlore.dev>
In-Reply-To: <438315@nixpkgs.nixlore.dev>
References: <438315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438315#issuecomment-3238128484
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438315`
Commit: `2e8bcf165b66b36b768e64a6c59c753f7e332a98`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- rstudio
- rstudioWrapper
- windmill

  :white_check_mark: 8 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio-server
- rstudioServerWrapper
- silverbullet

---

Error logs: `aarch64-linux`

rstudio
<pre>                 from /build/source/src/cpp/shared_core/include/shared_core/Logger.hpp:28,
                 from /build/source/src/cpp/shared_core/include/shared_core/Error.hpp:34,
                 from /build/source/src/cpp/session/modules/SessionGit.hpp:21,
                 from /build/source/src/cpp/session/modules/SessionGit.cpp:15:
In destructor 'std::__shared_count<_Lp>::~__shared_count() [with __gnu_cxx::_Lock_policy _Lp = __gnu_cxx::_S_atomic]',
    inlined from 'std::__shared_ptr<_Tp, _Lp>::~__shared_ptr() [with _Tp = rstudio::core::FilePath::Impl; __gnu_cxx::_Lock_policy _Lp = __gnu_cxx::_S_atomic]' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/shared_ptr_base.h:1525:7,
    inlined from 'std::shared_ptr<rstudio::core::FilePath::Impl>::~shared_ptr()' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/shared_ptr.h:175:11,
    inlined from 'rstudio::core::FilePath::~FilePath()' at /build/source/src/cpp/shared_core/include/shared_core/FilePath.hpp:80:7,
    inlined from 'rstudio::session::modules::source_control::FileWithStatus::~FileWithStatus()' at /build/source/src/cpp/session/modules/vcs/SessionVCSCore.hpp:52:8,
    inlined from 'constexpr void std::_Destroy(_Tp*) [with _Tp = rstudio::session::modules::source_control::FileWithStatus]' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:151:22,
    inlined from 'static void std::_Destroy_aux<<anonymous> >::__destroy(_ForwardIterator, _ForwardIterator) [with _ForwardIterator = __gnu_cxx::__normal_iterator<rstudio::session::modules::source_control::FileWithStatus*, std::vector<rstudio::session::modules::source_control::FileWithStatus> >; bool <anonymous> = false]' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:163:19,
    inlined from 'void std::_Destroy(_ForwardIterator, _ForwardIterator) [with _ForwardIterator = __gnu_cxx::__normal_iterator<rstudio::session::modules::source_control::FileWithStatus*, vector<rstudio::session::modules::source_control::FileWithStatus> >]' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:196:11,
    inlined from 'void std::_Destroy(_ForwardIterator, _ForwardIterator, allocator<_T2>&) [with _ForwardIterator = __gnu_cxx::__normal_iterator<rstudio::session::modules::source_control::FileWithStatus*, vector<rstudio::session::modules::source_control::FileWithStatus> >; _Tp = rstudio::session::modules::source_control::FileWithStatus]' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h:993:20,
    inlined from 'std::vector<_Tp, _Alloc>& std::vector<_Tp, _Alloc>::operator=(const std::vector<_Tp, _Alloc>&) [with _Tp = rstudio::session::modules::source_control::FileWithStatus; _Alloc = std::allocator<rstudio::session::modules::source_control::FileWithStatus>]' at /nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/vector.tcc:250:21,
    inlined from 'rstudio::session::modules::source_control::StatusResult::StatusResult(const std::vector<rstudio::session::modules::source_control::FileWithStatus>&)' at /build/source/src/cpp/session/modules/vcs/SessionVCSCore.hpp:64:16:
/nix/store/v13xhaz2894n93q6zfzj029r6fxfjnyy-gcc-14.3.0/include/c++/14.3.0/bits/shared_ptr_base.h:1068:13: warning: potential null pointer dereference [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-null-dereference-Wnull-dereference8;;]
 1068 |         if (_M_pi != nullptr)
      |             ^~~~~
make[1]: *** [CMakeFiles/Makefile2:1344: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

windmill
<pre>   --> windmill-api/src/utils.rs:196:12
    |
196 | pub struct CriticalAlert {
    |            ^^^^^^^^^^^^^

warning: struct `Usage` is never constructed
   --> windmill-api/src/workspaces.rs:244:12
    |
244 | pub struct Usage {
    |            ^^^^^

warning: `windmill-api` (lib) generated 3 warnings

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `windmill` (bin "windmill")

Caused by:
  process didn't exit successfully: `/nix/store/b4a96mfsxblr7fk6rnmwz3rih0hnbcjf-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name windmill --edition=2021 src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto=thin --cfg 'feature="bigquery"' --cfg 'feature="cloud"' --cfg 'feature="csharp"' --cfg 'feature="default"' --cfg 'feature="deno_core"' --cfg 'feature="dind"' --cfg 'feature="embedding"' --cfg 'feature="http_trigger"' --cfg 'feature="jemalloc"' --cfg 'feature="kafka"' --cfg 'feature="license"' --cfg 'feature="mssql"' --cfg 'feature="mysql"' --cfg 'feature="oauth2"' --cfg 'feature="openidconnect"' --cfg 'feature="otel"' --cfg 'feature="parquet"' --cfg 'feature="php"' --cfg 'feature="prometheus"' --cfg 'feature="python"' --cfg 'feature="smtp"' --cfg 'feature="static_frontend"' --cfg 'feature="websocket"' --cfg 'feature="zip"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("benchmark", "bigquery", "cloud", "csharp", "default", "deno_core", "dind", "embedding", "enterprise", "enterprise_saml", "flow_testing", "http_trigger", "jemalloc", "kafka", "license", "loki", "mssql", "mysql", "nats", "oauth2", "openidconnect", "oracledb", "otel", "parquet", "php", "postgres_trigger", "prometheus", "python", "rust", "scoped_cache", "smtp", "sqlx", "sqs_trigger", "static_frontend", "stripe", "tantivy", "websocket", "zip"))' -C metadata=7a4cef0562970c32 -C extra-filename=-7573064e26d59fe7 --out-dir /build/source/backend/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/cc -C incremental=/build/source/backend/target/aarch64-unknown-linux-gnu/release/incremental -L dependency=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/backend/target/release/deps --extern anyhow=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-8e9bd80aab1d8e84.rlib --extern base64=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libbase64-6e22f11e4b18aece.rlib --extern chrono=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libchrono-87a352250e77540f.rlib --extern deno_core=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libdeno_core-ec71a6f6f8b8989c.rlib --extern dotenv=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libdotenv-f651ac40caac24c9.rlib --extern futures=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libfutures-afccde2bd1ec7d61.rlib --extern gethostname=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libgethostname-e1b87121b844862a.rlib --extern git_version=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libgit_version-d989e6619fb40527.rlib --extern lazy_static=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/liblazy_static-4d5e642989486d80.rlib --extern memchr=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libmemchr-a3dbeaa8b4188a15.rlib --extern object_store=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libobject_store-622e172688b86532.rlib --extern once_cell=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libonce_cell-a0ea0a78c51d02c6.rlib --extern prometheus=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libprometheus-80feaaddbc3ad0be.rlib --extern quote=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libquote-5247d938a6f4c4e8.rlib --extern rand=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/librand-8da2f3dd01c57a65.rlib --extern serde=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libserde-90f01ab957657e87.rlib --extern serde_json=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-5a6558a5c06e1cc1.rlib --extern sha2=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libsha2-272ebad3183f5cb5.rlib --extern sqlx=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libsqlx-03044a6388184574.rlib --extern tikv_jemalloc_ctl=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtikv_jemalloc_ctl-329be5d609ffe90d.rlib --extern tikv_jemalloc_sys=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtikv_jemalloc_sys-004da77dca3c6cf4.rlib --extern tikv_jemallocator=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtikv_jemallocator-288dcd5541b0a31a.rlib --extern tokio=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokio-4bcbc9ee783148ab.rlib --extern tracing=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtracing-1cce0b6f8b4c9009.rlib --extern url=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/liburl-426ff3f8d017a360.rlib --extern uuid=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libuuid-facf2929cd0db6fa.rlib --extern v8=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libv8-3603940830345341.rlib --extern windmill_api=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_api-d3348db1f7544237.rlib --extern windmill_common=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_common-da3b2185a9ffc543.rlib --extern windmill_git_sync=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_git_sync-73e2af57fe6790a2.rlib --extern windmill_queue=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_queue-3c003bedfea787dc.rlib --extern windmill_worker=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_worker-b6d2509ba008bd60.rlib -Cforce-frame-pointers=yes -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/bzip2-sys-daa279ebecefd5c3/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/libz-sys-c97ff89a857778dc/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/libz-sys-c97ff89a857778dc/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/lzma-sys-217c8848ada377f1/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-8de8a41af8620b68/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/ring-a05db124f796795f/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/openssl-sys-6fbf089b24c42125/out/openssl-build/install/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-709a5b958b2edd3e/out/build/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/blake3-77eab808675feff7/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/ring-84c4024228502a94/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/rdkafka-sys-2201c052d6106576/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/esaxx-rs-a9893d0983203583/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/onig_sys-fde5e10c72abbc43/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/psm-9e8063437d5baf96/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/tree-sitter-e38523d32cd5e5bd/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/tree-sitter-c-sharp-51fd4d3463b694c7/out -L /build/source/backend/target/aarch64-unknown-linux-gnu/release/gn_out/obj` (exit status: 101)</pre>
