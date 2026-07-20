From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-graphics-compiler: 2.36.3 -> 2.38.2
Date: Mon, 20 Jul 2026 14:27:51 +0000
Message-ID: <542557.c5023375911@nixpkgs.nixlore.dev>
In-Reply-To: <542557@nixpkgs.nixlore.dev>
References: <542557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542557#issuecomment-5023375911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failure seems to be unrelated:
```
2026-07-16T16:48:52.0501455Z intel-llvm-unstable> FAILED: [code=1] lib/nativecpu_utils.bc /build/source/build/lib/nativecpu_utils.bc
2026-07-16T16:48:52.0505014Z intel-llvm-unstable> cd /build/source/build/tools/libdevice && /nix/store/461bw93pijjc8109g9saqd9lmn9hnfd4-ccWrapperStub-wrapper-/bin/clang++ -Wno-sycl-strict -Wno-undefined-internal -sycl-std=2020 --target=x86_64-pc-linux-gnu -fsycl-device-only -fsycl-device-obj=llvmir -fsycl-targets=native_cpu -fno-sycl-libspirv -Wno-unsafe-libspirv-not-linked -I /build/source/build/include -I /build/source/unified-runtime/source/adapters/native_cpu /build/source/libdevice/nativecpu_utils.cpp -o /build/source/build/./lib/nativecpu_utils.bc
2026-07-16T16:48:52.0509614Z intel-llvm-unstable> Warning: supplying the --target x86_64-pc-linux-gnu != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
2026-07-16T16:48:52.0511860Z intel-llvm-unstable> clang-22: warning: argument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument]
2026-07-16T16:48:52.0513361Z intel-llvm-unstable> clang-22: warning: argument unused during compilation: '-mno-omit-leaf-frame-pointer' [-Wunused-command-line-argument]
2026-07-16T16:48:52.0515294Z intel-llvm-unstable> clang-22: warning: argument unused during compilation: '-Wl,-dynamic-linker=/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/ld-linux-x86-64.so.2' [-Wunused-command-line-argument]
2026-07-16T16:48:52.0517083Z intel-llvm-unstable> clang-22: warning: argument unused during compilation: '-Wl,-rpath' [-Wunused-command-line-argument]
2026-07-16T16:48:52.0518933Z intel-llvm-unstable> clang-22: warning: argument unused during compilation: '-Wl,/nix/store/apaq0xi29ayg14g88ay5cyr2bm4abvh0-intel-llvm-unstable-2025-11-14-lib/lib' [-Wunused-command-line-argument]
2026-07-16T16:48:52.0520609Z intel-llvm-unstable> /build/source/libdevice/nativecpu_utils.cpp:18:10: fatal error: 'cstdint' file not found
2026-07-16T16:48:52.0522076Z intel-llvm-unstable>    18 | #include <cstdint>
2026-07-16T16:48:52.0522925Z intel-llvm-unstable>       |          ^~~~~~~~~
2026-07-16T16:48:52.0523699Z intel-llvm-unstable> 1 error generated.
2026-07-16T16:48:52.1633920Z intel-llvm-unstable> [4088/5673] Building CXX object tools/libclc/utils/CMakeFiles/prepare_builtins.dir/prepare-builtins.cpp.o
2026-07-16T16:49:04.8022776Z intel-llvm-unstable> [4089/5673] Building CXX object tools/libclc/utils/libclc-remangler/CMakeFiles/libclc-remangler.dir/LibclcRemangler.cpp.o
2026-07-16T16:49:14.2944479Z intel-llvm-unstable> [4090/5673] Generating obj.libclc.dir/native_cpu/builtins.opt.libspirv-native_cpu.bc
2026-07-16T16:49:14.2946341Z intel-llvm-unstable> /build/source/build/bin/opt: WARNING: failed to create target machine for 'native_cpu': unable to get target for 'native_cpu', see --version and --triple.
2026-07-16T16:49:14.2948170Z intel-llvm-unstable> ninja: build stopped: subcommand failed.
2026-07-16T16:49:18.5526489Z error: Cannot build '/nix/store/cshhi0hqcysbi6ycprnhfn0v2mvs1cf7-intel-llvm-unstable-2025-11-14.drv'.
```
