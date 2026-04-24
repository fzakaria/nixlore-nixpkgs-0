From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Fri, 24 Apr 2026 09:43:06 +0000
Message-ID: <511825.c4312172765@nixpkgs.nixlore.dev>
In-Reply-To: <511825@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#issuecomment-4312172765
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build plugins on Darwin, and it failed to compile, so I disabled Darwin for Rust plugins
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/jigrpa64gfskr16slxfqcs0m3wdvjqh8-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-54417-3237001534/source/Cargo.lock and /nix/var/nix/builds/nix-54417-3237001534/vim-zellij-navigator-0.3.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target wasm32-wasip1 --offline --profile release
   Compiling libc v0.2.172
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.9
   Compiling autocfg v1.0.1
   Compiling version_check v0.9.4
   Compiling memchr v2.5.0
   Compiling quote v1.0.40
   Compiling cfg-if v1.0.0
   Compiling ahash v0.7.6
   Compiling cc v1.0.79
   Compiling syn v2.0.101
   Compiling backtrace v0.3.67
   Compiling bitflags v1.3.2
   Compiling io-lifetimes v1.0.11
   Compiling syn v1.0.109
   Compiling rustix v0.37.20
   Compiling getrandom v0.2.10
   Compiling errno v0.3.1
   Compiling once_cell v1.18.0
   Compiling aho-corasick v1.0.2
   Compiling crossbeam-utils v0.8.16
   Compiling regex-syntax v0.7.2
   Compiling regex v1.8.4
   Compiling hashbrown v0.12.3
   Compiling proc-macro-error-attr v1.0.4
   Compiling serde v1.0.164
   Compiling wasi v0.11.0+wasi-snapshot-preview1
   Compiling gimli v0.27.2
   Compiling anyhow v1.0.71
   Compiling adler v1.0.2
   Compiling miniz_oxide v0.6.2
   Compiling unicode-linebreak v0.1.4
error: linking with `/nix/store/s7qlr26bmc6n4r607scz8iiwcg6yg4ic-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/s7qlr26bmc6n4r607scz8iiwcg6yg4ic-clang-wrapper-21.1.8/bin/cc" "/nix/var/nix/builds/nix-54417-3237001534/source/target/release/build/unicode-linebreak-44006f4884b44747/rustcfhdWNx/symbols.o" "<10 object files omitted>" "/nix/var/nix/builds/nix-54417-3237001534/source/target/release/deps/{libregex-8f96b35dff810354,libaho_corasick-e6abc94e0fa27b4a,libmemchr-223a1acbd7a57f61,libregex_syntax-1edbc7dceab645ca,libhashbrown-97a480f1dd1e8537,libahash-26536b316c52b73b,libgetrandom-376235729e4ff093,liblibc-a3804dfc1b4247cd,libcfg_if-8f5d4dcf7ea52ab4,libonce_cell-c7aff69da6510c65}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.0.0" "-o" "/nix/var/nix/builds/nix-54417-3237001534/source/target/release/build/unicode-linebreak-44006f4884b44747/build_script_build-44006f4884b44747" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: library not found for -liconv
          clang: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: could not compile `unicode-linebreak` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
