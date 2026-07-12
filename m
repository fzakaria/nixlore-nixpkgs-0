From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.11.1 -> 1.11.2
Date: Sun, 12 Jul 2026 15:00:12 +0000
Message-ID: <541043.c4951633617@nixpkgs.nixlore.dev>
In-Reply-To: <541043@nixpkgs.nixlore.dev>
References: <541043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541043#issuecomment-4951633617
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure is in a dependency, `ccextractor`: 

```
> test parser::tests::cea708_1 ... ok
┃        > test decoder::timing::test::test_get_visible_end ... ok
┃        >
┃        > thread 'decoder::service_decoder::test::test_process_ff' (10131) panicked at /rustc/31fca3adb283cc9dfd5…
┃        > unsafe precondition(s) violated: NonNull::new_unchecked requires that the pointer is non-null
┃        >
┃        > This indicates a bug in the program. This Undefined Behavior check is optional, and cannot be relied on…
┃        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        > thread caused non-unwinding panic. aborting.
┃        > error: test failed, to rerun pass `--lib`
┃        >
┃        > Caused by:
┃        >   process didn't exit successfully: `/build/source/src/rust/target/debug/deps/ccx_rust-56d9c2b62d69a6a4…
┃        >
┃        >
┃        > 0% tests passed, 1 tests failed out of 1
┃        >
┃        > Total Test time (real) = 127.05 sec
┃        >
┃        > The following tests FAILED:
┃        > 	  1 - ccx_rust_test (Failed)
┃        > Errors while running CTest
┃        > FAILED: [code=8] CMakeFiles/test.util
┃        > cd /build/source/build && /nix/store/rfad6gqp02yfhjkh7m080jzcrq104jq8-cmake-4.1.2/bin/ctest --verbose
┃        > ninja: build stopped: subcommand failed.
```

`tdarr` depends on `handbrake` (thus the rebuild) and `ccextractor`. There is an open PR #532947 to update `ccextractor`.
