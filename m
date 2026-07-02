From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Thu, 02 Jul 2026 02:12:41 +0000
Message-ID: <537429.c4861577791@nixpkgs.nixlore.dev>
In-Reply-To: <537429@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#issuecomment-4861577791
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks Firefox.

``` 
1:06.07 Using wasi sysroot in /nix/store/p6caa6z4cc8iq64ba7frb6f3fd5mcpjp-wasi-sysroot
 1:06.07 checking for the wasm C compiler... /nix/store/yvn4ycgnv8lgdikj2a61dm91wl9ag4vg-wasm32-unknown-wasip1-clang-wrapper-21.1.8/bin/wasm32-unknown-wasip1-cc
 1:06.17 checking whether the wasm C compiler can be used... yes
 1:06.17 checking the wasm C compiler version... 21.1.8
 1:06.23 checking the wasm C compiler works... yes
 1:06.29 checking the wasm C compiler can find wasi headers... yes
 1:06.41 checking the wasm C linker can find wasi libraries... yes
 1:06.41 checking for the wasm C++ compiler... /nix/store/yvn4ycgnv8lgdikj2a61dm91wl9ag4vg-wasm32-unknown-wasip1-clang-wrapper-21.1.8/bin/wasm32-unknown-wasip1-c++
 1:06.57 checking whether the wasm C++ compiler can be used... yes
 1:06.57 checking the wasm C++ compiler version... 21.1.8
 1:06.63 checking the wasm C++ compiler works... yes
 1:06.69 checking the wasm C++ compiler can find wasi headers... yes
 1:06.82 checking the wasm C++ linker can find wasi libraries...
 1:06.82 DEBUG: Creating `/build/conftestnbosqhyp.cpp` with content:
 1:06.82 DEBUG: | int
 1:06.82 DEBUG: | main(void)
 1:06.82 DEBUG: | {
 1:06.82 DEBUG: |
 1:06.82 DEBUG: |   ;
 1:06.82 DEBUG: |   return 0;
 1:06.82 DEBUG: | }
 1:06.82 DEBUG: Executing: `/nix/store/yvn4ycgnv8lgdikj2a61dm91wl9ag4vg-wasm32-unknown-wasip1-clang-wrapper-21.1.8/bin/wasm32-unknown-wasip1-c++ -std=gnu++20 /build/conftestnbosqhyp.cpp --sysroot=/nix/store/p6caa6z4cc8iq64ba7frb6f3fd5mcpjp-wasi-sysroot`
 1:06.82 DEBUG: The command returned non-zero exit status 1.
 1:06.82 DEBUG: Its error output was:
 1:06.82 DEBUG: | wasm-ld: error: unable to find library -lc++
 1:06.82 DEBUG: | wasm-ld: error: unable to find library -lc++abi
 1:06.82 DEBUG: | clang++: error: linker command failed with exit code 1 (use -v to see invocation)
 1:06.82 ERROR: Cannot find wasi libraries or problem with the wasm linker. Please fix the problem. Or build with --without-wasm-sandboxed-libraries.
 1:06.98 E *** Fix above errors and then restart with "./mach build"
