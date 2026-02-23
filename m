From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Mon, 23 Feb 2026 15:05:20 +0000
Message-ID: <463720.c3945297832@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-3945297832
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wasm-ld is just Rust re-exporting LLD under a different name though, isn't it? It's surprising we even need to specify the linker since LLD is the default for the target.

You are right, `buildPackages.rustc.llvmPackages.lld` is the same as `buildPackages.lld`, didn't know that. By default, it tries to use `/nix/store/...-wasm32-unknown-wasi-clang-wrapper-21.1.8/bin/wasm32-unknown-wasi-cc` and rust provides some arguments that I guess are specific to `wasm-ld`
```
+ "/nix/store/c5b62mrlnsc6mm22kr9asv7i129vn04g-wasm32-unknown-wasi-clang-wrapper-21.1.8/bin/wasm32-unknown-wasi-cc" "-flavor" "wasm" "--export" "__main_void" "-z" "stack-size=1048576" "--stack-first" "--allow-undefined" "--no-demangle" "<sysroot>/lib/rustlib/wasm32-wasip1/lib/self-contained/crt1-command.o" "<2 object files omitted>" "<sysroot>/lib/rustlib/wasm32-wasip1/lib/{libpanic_abort-*,libstd-*,libwasi-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*}.rlib" "-l" "c" "<sysroot>/lib/rustlib/wasm32-wasip1/lib/{librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-L" "<sysroot>/lib/rustlib/wasm32-wasip1/lib/self-contained" "-o" "/build/wasitest/target/wasm32-wasip1/release/deps/hello_world-54c81c41eb807f3f.wasm" "--gc-sections" "-O3" "/build/wasitest/target/wasm32-wasip1/release/deps/hello_world_audit_data.o"
some arguments are omitted. use `--verbose` to show all linker arguments
clang: error: unknown argument: '-flavor'
clang: error: unknown argument: '--export'
clang: error: unknown argument: '--stack-first'
clang: error: unknown argument: '--allow-undefined'
clang: error: unknown argument: '--no-demangle'
clang: error: unknown argument: '--gc-sections'
clang: error: no such file or directory: 'wasm'
clang: error: no such file or directory: '__main_void'
```
I have tried to tinker with these lines (I think this is where clang appears), but couldn't find anything that would work

https://github.com/NixOS/nixpkgs/blob/f841dfb5b36cfc2f8f4e5194baf102127ce2a8c6/pkgs/development/compilers/rust/rustc.nix#L214-L216
