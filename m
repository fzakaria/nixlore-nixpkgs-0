From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.22.4 -> 0.22.5
Date: Fri, 03 Apr 2026 15:11:41 +0000
Message-ID: <506313.c4183885770@nixpkgs.nixlore.dev>
In-Reply-To: <506313@nixpkgs.nixlore.dev>
References: <506313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506313#issuecomment-4183885770
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pg_search> error: failed to run custom build command for `lindera-ipadic v1.5.1`
pg_search> note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.
pg_search>
pg_search> Caused by:
pg_search>   process didn't exit successfully: `/build/source/target/release/build/lindera-ipadic-a32852d315331953/build-script-build` (exit status: 1)
pg_search>   --- stdout
pg_search>   cargo:rerun-if-changed=build.rs
pg_search>   cargo:rerun-if-changed=Cargo.toml
pg_search>   cargo:rerun-if-env-changed=LINDERA_CACHE
pg_search>   cargo:rerun-if-env-changed=DOCS_RS
pg_search>   cargo::rustc-env=LINDERA_WORKDIR=/build/lindera-cache/1.5.1
pg_search>
pg_search>   --- stderr
pg_search>   Error: LinderaError { kind: Io, source: Failed to build HTTP client
pg_search>
pg_search>   Caused by:
pg_search>       0: builder error
pg_search>       1: unexpected error: No CA certificates were loaded from the system
pg_search>
pg_search>   Stack backtrace:
pg_search>      0: anyhow::error::<impl core::convert::From<E> for anyhow::Error>::from
pg_search>      1: <T as core::convert::Into<U>>::into
pg_search>      2: anyhow::kind::Trait::new
pg_search>      3: lindera_dictionary::assets::fetch::{{closure}}::{{closure}}
pg_search>      4: core::result::Result<T,E>::map_err
pg_search>      5: lindera_dictionary::assets::fetch::{{closure}}
pg_search>      6: build_script_build::main::{{closure}}
pg_search>      7: <core::pin::Pin<P> as core::future::future::Future>::poll
pg_search>      8: tokio::runtime::scheduler::current_thread::CoreGuard::block_on::{{closure}}::{{closure}}::{{closure}}
pg_search>      9: tokio::runtime::scheduler::current_thread::CoreGuard::block_on::{{closure}}::{{closure}}
pg_search>     10: tokio::runtime::scheduler::current_thread::Context::enter
pg_search>     11: tokio::runtime::scheduler::current_thread::CoreGuard::block_on::{{closure}}
pg_search>     12: tokio::runtime::scheduler::current_thread::CoreGuard::enter::{{closure}}
pg_search>     13: tokio::runtime::context::scoped::Scoped<T>::set
pg_search>     14: tokio::runtime::context::set_scheduler::{{closure}}
pg_search>     15: std::thread::local::LocalKey<T>::try_with
pg_search>     16: std::thread::local::LocalKey<T>::with
pg_search>     17: tokio::runtime::context::set_scheduler
pg_search>     18: tokio::runtime::scheduler::current_thread::CoreGuard::enter
pg_search>     19: tokio::runtime::scheduler::current_thread::CoreGuard::block_on
pg_search>     20: tokio::runtime::scheduler::current_thread::CurrentThread::block_on::{{closure}}
pg_search>     21: tokio::runtime::context::runtime::enter_runtime
pg_search>     22: tokio::runtime::scheduler::current_thread::CurrentThread::block_on
pg_search>     23: tokio::runtime::runtime::Runtime::block_on_inner
pg_search>     24: tokio::runtime::runtime::Runtime::block_on
pg_search>     25: build_script_build::main
pg_search>     26: core::ops::function::FnOnce::call_once
pg_search>     27: std::sys::backtrace::__rust_begin_short_backtrace
pg_search>     28: std::rt::lang_start::{{closure}}
pg_search>     29: std::rt::lang_start_internal
pg_search>     30: std::rt::lang_start
pg_search>     31: main
pg_search>     32: __libc_start_call_main
pg_search>     33: __libc_start_main_alias_2
pg_search>     34: _start }
```
