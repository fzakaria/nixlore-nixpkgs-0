From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: fix cross compilation
Date: Mon, 30 Mar 2026 05:24:10 +0000
Message-ID: <480539.c4152314692@nixpkgs.nixlore.dev>
In-Reply-To: <480539@nixpkgs.nixlore.dev>
References: <480539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480539#issuecomment-4152314692
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this, and I think the problem is in `bindgenHook`, not thin-provisioning-tools. When cross-compiling, bindgen uses libclang's C API directly rather than the clang binary, so it never goes through the cc-wrapper that injects `-target <triple>`. The riscv64 glibc headers end up in `BINDGEN_EXTRA_CLANG_ARGS` via `libc-cflags`, but without `--target=riscv64-unknown-linux-gnu`, libclang doesn't define `__riscv_xlen` and `bits/wordsize.h` hits `#error "unsupported ABI"`.

Using `pkgsBuildBuild` sidesteps this by parsing build-platform headers instead, which is why it breaks aarch64 cross too. x86_64 `stubs.h` pulls in `stubs-32.h` which isn't installed. It'd also produce bindings from the wrong platform's type layouts.

I think the fix is to add `--target=${stdenv.targetPlatform.config}` to `BINDGEN_EXTRA_CLANG_ARGS` in the hook when `targetPlatform != hostPlatform`. Meson already does the same thing in `lib/meson.nix`. I've verified `pkgsCross.riscv64.thin-provisioning-tools` builds with this.
