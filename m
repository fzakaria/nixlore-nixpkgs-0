From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov
Date: Thu, 04 Dec 2025 22:32:03 +0000
Message-ID: <467882.c3614586019@nixpkgs.nixlore.dev>
In-Reply-To: <467882@nixpkgs.nixlore.dev>
References: <467882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467882#issuecomment-3614586019
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how related this is but when trying to run `cargo hfuzz` in Nix derivation, it seems to try to write files to nix store containing the source:

```
       >   clang -c -O3 -mtune=native -funroll-loops -std=c11 -I/usr/local/include -D_GNU_SOURCE -Wall -We
xtra -Werror -Wno-format-truncation -Wno-override-init -I. -D_FILE_OFFSET_BITS=64 -Wno-initializer-overrid
es -Wno-unknown-warning-option -Wno-gnu-empty-initializer -Wno-format-pedantic -Wno-gnu-statement-expressi
on -mllvm -inline-threshold=2000 -D_HF_ARCH_LINUX -g -ggdb -g3 -fblocks -o cmdline.o cmdline.c
       >   make: Leaving directory '/nix/store/q7yhjb6cs5193z84z46g137439alr7sh-cargo-package-honggfuzz-0.
5.55/honggfuzz'
       >
       >   --- stderr
       >   warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       >   error: unable to open output file 'cmdline.o': 'Permission denied'
       >   1 error generated.
       >   make: *** [Makefile:263: cmdline.o] Error 1
       >
       >   thread 'main' panicked at /nix/store/79ag7g79jji3s8xyv2blygvcvl3xppkz-vendor-cargo-deps/c19b7c6
f923b580ac259164a89f2577984ad5ab09ee9d583b888f934adbbe8d0/honggfuzz-0.5.55/build.rs:49:5:
       >   assertion failed: status.success()
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

I guess it might be a `hongfuzz`'s Rust crate build.rs issue...
