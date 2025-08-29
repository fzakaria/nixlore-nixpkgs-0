From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.4 -> 2.4.5
Date: Fri, 29 Aug 2025 18:53:54 +0000
Message-ID: <438315.c3237926372@nixpkgs.nixlore.dev>
In-Reply-To: <438315@nixpkgs.nixlore.dev>
References: <438315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438315#issuecomment-3237926372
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

  :x: 5 packages failed to build:

- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- windmill

  :white_check_mark: 6 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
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

rstudio-server
<pre>     [exec] dist-rstudio/panmirror.js.map 8577.82 KiB
     [exec] Done in 13.46s.
     [copy] Copying 2 files to /build/source/src/gwt/www/js/panmirror
     [java] Compiling module org.rstudio.studio.RStudio
     [java]    Computing all possible rebind results for 'org.rstudio.studio.client.rsconnect.RsconnectConstants'
     [java]       Rebinding org.rstudio.studio.client.rsconnect.RsconnectConstants
     [java]          Invoking generator com.google.gwt.i18n.rebind.LocalizableGenerator
     [java]             Processing interface org.rstudio.studio.client.rsconnect.RsconnectConstants
     [java]                Generating method body for envVarsPublishMessage()
     [java]                   [WARN] Plural form 'one' unknown in com.google.gwt.i18n.client.impl.plurals.DefaultRule: ignoring
     [java]    Compiling 1 permutation
     [java]       Compiling permutation 0...

BUILD FAILED
/build/source/src/gwt/build.xml:187: Java returned: 137

Total time: 3 minutes 19 seconds
make[2]: *** [src/gwt/CMakeFiles/gwt_build.dir/build.make:2706: src/gwt/timestamp] Error 137
make[1]: *** [CMakeFiles/Makefile2:687: src/gwt/CMakeFiles/gwt_build.dir/all] Error 2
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

thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:109:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: `windmill-api` (lib) generated 3 warnings
error: could not compile `windmill-api` (lib); 3 warnings emitted

Caused by:
  process didn't exit successfully: `/nix/store/b4a96mfsxblr7fk6rnmwz3rih0hnbcjf-cargo-auditable-0.6.5/bin/cargo-auditable rustc --crate-name windmill_api --edition=2021 windmill-api/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C linker-plugin-lto --cfg 'feature="embedding"' --cfg 'feature="http_trigger"' --cfg 'feature="kafka"' --cfg 'feature="license"' --cfg 'feature="oauth2"' --cfg 'feature="openidconnect"' --cfg 'feature="parquet"' --cfg 'feature="prometheus"' --cfg 'feature="smtp"' --cfg 'feature="static_frontend"' --cfg 'feature="websocket"' --cfg 'feature="zip"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("benchmark", "default", "embedding", "enterprise", "enterprise_saml", "http_trigger", "kafka", "license", "nats", "oauth2", "openidconnect", "parquet", "postgres_trigger", "prometheus", "smtp", "sqs_trigger", "static_frontend", "stripe", "tantivy", "websocket", "zip"))' -C metadata=faa0c8c861103eb4 -C extra-filename=-d3348db1f7544237 --out-dir /build/source/backend/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/sf05r8srgh21m1804jvagbidggh05n08-gcc-wrapper-14.3.0/bin/cc -C incremental=/build/source/backend/target/aarch64-unknown-linux-gnu/release/incremental -L dependency=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/backend/target/release/deps --extern anyhow=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-8e9bd80aab1d8e84.rmeta --extern argon2=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libargon2-6b78eb8951d2ae46.rmeta --extern oauth2=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/liboauth2-195cdd49310e85f6.rmeta --extern async_recursion=/build/source/backend/target/release/deps/libasync_recursion-4b0af2c838796ba3.so --extern async_stream=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libasync_stream-f7d7977daadf82f3.rmeta --extern async_zip=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libasync_zip-89904d7b283f3eb8.rmeta --extern axum=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libaxum-8f8f565d9212a438.rmeta --extern base32=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libbase32-88e43aa56d1f83d6.rmeta --extern base64=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libbase64-6e22f11e4b18aece.rmeta --extern bytes=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libbytes-87941444f1b4d28d.rmeta --extern candle_core=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libcandle_core-9084b02142a6b27d.rmeta --extern candle_nn=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libcandle_nn-7219667c56d93ef1.rmeta --extern candle_transformers=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libcandle_transformers-e38a6cd79411c65a.rmeta --extern chrono=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libchrono-87a352250e77540f.rmeta --extern chrono_tz=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libchrono_tz-3ce76eeca71d9181.rmeta --extern const_format=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libconst_format-34f69e2268d98524.rmeta --extern cookie=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libcookie-53e1125608e48e49.rmeta --extern cron=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libcron-ef17d742908467d1.rmeta --extern datafusion=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libdatafusion-690ade1b05ae0441.rmeta --extern futures=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libfutures-afccde2bd1ec7d61.rmeta --extern git_version=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libgit_version-d989e6619fb40527.rmeta --extern hex=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libhex-a8735340c0f239c4.rmeta --extern hf_hub=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libhf_hub-efc0dffb9bd34bbe.rmeta --extern hmac=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libhmac-a6cbf47c0ece81c8.rmeta --extern http=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libhttp-f79dc261a5368af5.rmeta --extern hyper=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libhyper-9e94339860a3dcf9.rmeta --extern itertools=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libitertools-b3e352cd5b6869d7.rmeta --extern jsonwebtoken=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libjsonwebtoken-70090d6242c96482.rmeta --extern lazy_static=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/liblazy_static-4d5e642989486d80.rmeta --extern magic_crypt=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libmagic_crypt-15c72423d41d523a.rmeta --extern mail_parser=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libmail_parser-ad5546e47263a7d2.rmeta --extern matchit=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libmatchit-d12ac5fc56e9a8c5.rmeta --extern mime_guess=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libmime_guess-8053a3e6e1da82e8.rmeta --extern native_tls=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libnative_tls-b10c908491c51880.rmeta --extern object_store=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libobject_store-622e172688b86532.rmeta --extern openidconnect=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libopenidconnect-c0ec2de02dcb647f.rmeta --extern openssl=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libopenssl-ad55e36cdcd4e11a.rmeta --extern pin_project=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libpin_project-bf7b561f3f0dc9fe.rmeta --extern prometheus=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libprometheus-80feaaddbc3ad0be.rmeta --extern quick_cache=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libquick_cache-3b156eb62db3cdc7.rmeta --extern rand=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/librand-8da2f3dd01c57a65.rmeta --extern rdkafka=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/librdkafka-baec6bab2f595d39.rmeta --extern regex=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libregex-c3e174b3aaeba354.rmeta --extern reqwest=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libreqwest-4b46324a4090228d.rmeta --extern rsa=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/librsa-168bc32a70b3ca76.rmeta --extern rust_embed=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/librust_embed-45c14c17c7202acc.rmeta --extern serde=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libserde-90f01ab957657e87.rmeta --extern serde_json=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-5a6558a5c06e1cc1.rmeta --extern serde_urlencoded=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libserde_urlencoded-0ebd8c976fddfc37.rmeta --extern sha2=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libsha2-272ebad3183f5cb5.rmeta --extern sql_builder=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libsql_builder-82715cb195afde1b.rmeta --extern sqlx=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libsqlx-03044a6388184574.rmeta --extern tempfile=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtempfile-426ee212b61b7058.rmeta --extern time=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtime-19dc1719fa8eb1e4.rmeta --extern tinyvector=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtinyvector-42f85354964452f6.rmeta --extern tokenizers=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokenizers-c0ecc4fbd0a3958d.rmeta --extern tokio=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokio-4bcbc9ee783148ab.rmeta --extern tokio_native_tls=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokio_native_tls-f246cfd0fba84c69.rmeta --extern tokio_tar=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokio_tar-e599f42bec08c66f.rmeta --extern tokio_tungstenite=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokio_tungstenite-c7d3cd2911828623.rmeta --extern tokio_util=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtokio_util-e34af2503f1de5ed.rmeta --extern tower=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtower-60179949331243cb.rmeta --extern tower_cookies=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtower_cookies-94c9ed12b39c0fb7.rmeta --extern tower_http=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtower_http-d8f38c42d0793241.rmeta --extern tracing=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtracing-1cce0b6f8b4c9009.rmeta --extern tracing_subscriber=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-250f50408ab8239a.rmeta --extern ulid=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libulid-7e95f39b00a1baf0.rmeta --extern url=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/liburl-426ff3f8d017a360.rmeta --extern urlencoding=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/liburlencoding-caf68e0548f3b99f.rmeta --extern uuid=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libuuid-facf2929cd0db6fa.rmeta --extern windmill_audit=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_audit-f60baa323b85d799.rmeta --extern windmill_common=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_common-da3b2185a9ffc543.rmeta --extern windmill_git_sync=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_git_sync-73e2af57fe6790a2.rmeta --extern windmill_parser=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_parser-ecbe4cd0a655bcf4.rmeta --extern windmill_parser_py=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_parser_py-a6dd67421455b753.rmeta --extern windmill_parser_ts=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_parser_ts-bd2a8286c40e1755.rmeta --extern windmill_queue=/build/source/backend/target/aarch64-unknown-linux-gnu/release/deps/libwindmill_queue-3c003bedfea787dc.rmeta -Cforce-frame-pointers=yes -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/bzip2-sys-daa279ebecefd5c3/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/libz-sys-c97ff89a857778dc/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/libz-sys-c97ff89a857778dc/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/lzma-sys-217c8848ada377f1/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-8de8a41af8620b68/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/ring-a05db124f796795f/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/openssl-sys-6fbf089b24c42125/out/openssl-build/install/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/blake3-77eab808675feff7/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/ring-84c4024228502a94/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/rdkafka-sys-2201c052d6106576/out/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/esaxx-rs-a9893d0983203583/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/onig_sys-fde5e10c72abbc43/out -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/tikv-jemalloc-sys-709a5b958b2edd3e/out/build/lib -L native=/build/source/backend/target/aarch64-unknown-linux-gnu/release/build/psm-9e8063437d5baf96/out` (exit status: 101)</pre>
