From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an-unwrapped: 0.4.4 -> 0.5.2
Date: Sat, 28 Mar 2026 01:55:27 +0000
Message-ID: <487956.c4146351282@nixpkgs.nixlore.dev>
In-Reply-To: <487956@nixpkgs.nixlore.dev>
References: <487956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487956#issuecomment-4146351282
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried doing this update independently, and also tried current git since they've updated dependencies, with no luck due to the tests.
All encode tests fail with a panic "Failed to get VSScript API", which seems related to the Vaporsynth update to R73. Upstream claims R73 should work, so I have no idea what's going on here.

Failure example:
``````rust
failures:

---- encode_test_baseline_rav1e stdout ----

thread 'encode_test_baseline_rav1e' (5787) panicked at /build/rustc-1.93.0-src/library/core/src/ops/function.rs:250:5:
Unexpected failure.
code=1
stderr=``````
thread \'main\' (5791) panicked at /build/av1an-unwrapped-v0.5.2-vendor/vapoursynth-0.5.2/src/vsscript/mod.rs:83:28:
Failed to get VSScript API
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
```
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/av1an" "-i" "/build/source/av1an/tests/tt_sif.y4m" "-e" "rav1e" "--pix-format" "yuv420p" "--sc-method" "fast" "-y" "--temp" "/build/.tmprl2WTd" "-o" "/build/.tmptsW20B.mkv"`
code=1
stdout=""
stderr=```

thread \'main\' (5791) panicked at /build/av1an-unwrapped-v0.5.2-vendor/vapoursynth-0.5.2/src/vsscript/mod.rs:83:28:
Failed to get VSScript API
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
``````
