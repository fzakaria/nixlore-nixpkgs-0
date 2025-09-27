From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: remove esbuild use in tests, keep denort in a separate output
Date: Sat, 27 Sep 2025 11:30:25 +0000
Message-ID: <445232.c3341552981@nixpkgs.nixlore.dev>
In-Reply-To: <445232@nixpkgs.nixlore.dev>
References: <445232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445232#issuecomment-3341552981
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac is this test supposed to work with the fake esbuild we provide?
```
deno> [bundle_test 000.78]
deno> [bundle_test 000.78]
deno> [bundle_test 000.78] thread '<unnamed>' panicked at cli/tools/bundle/mod.rs:560:8:
deno> [bundle_test 000.78] called `Result::unwrap()` on an `Err` value: channel closed
deno> [bundle_test 000.78] note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
deno> [bundle_test 000.78] bundle: basic in-memory bundle succeeds and returns content ...
deno>
deno> thread 'js_unit_tests::bundle_test' panicked at tests/integration/js_unit_tests.rs:246:3:
deno> assertion `left == right` failed: Deno should have exited cleanly
deno>   left: Some(0)
deno>  right: Some(1)
deno> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
deno>
deno>
deno> failures:
deno>     js_unit_tests::bundle_test
```
