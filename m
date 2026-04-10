From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocelot: init at 0.5.2
Date: Fri, 10 Apr 2026 09:18:06 +0000
Message-ID: <508434.c4222482764@nixpkgs.nixlore.dev>
In-Reply-To: <508434@nixpkgs.nixlore.dev>
References: <508434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508434#issuecomment-4222482764
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails for aarch64-linux in the tests:

```
  > ---- crates/test-utils/src/lib.rs - run_in_namespace (line 98) stdout ----
       > Test executable failed (exit status: 101).
       >
       > stderr:
       >
       > thread 'main' (1) panicked at /build/rustdoctestiazVzI/doctest_bundle_2024.rs:27:4:
       > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       > thread 'main' (2838) panicked at /build/rustdoctestiazVzI/doctest_bundle_2024.rs:28:1:
       > assertion `left == right` failed
       >   left: 101
       >  right: 0
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24233474220/job/70750252169#step:6:1188
