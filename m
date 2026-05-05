From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Tue, 05 May 2026 02:32:37 +0000
Message-ID: <516705.c4376151906@nixpkgs.nixlore.dev>
In-Reply-To: <516705@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#issuecomment-4376151906
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516705`
Commit: [`991cd371aeb3acd8675ea9835010ebc9e7f22fc4`](https://github.com/NixOS/nixpkgs/commit/991cd371aeb3acd8675ea9835010ebc9e7f22fc4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/991cd371aeb3acd8675ea9835010ebc9e7f22fc4..pull/516705/head))
Merge: [`9afe61059ed12aaaee3529e5dd51e9cdaad3e879`](https://github.com/NixOS/nixpkgs/commit/9afe61059ed12aaaee3529e5dd51e9cdaad3e879)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25353578877

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasmer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasmer

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wasmer

---

Error logs: `x86_64-darwin`

wasmer
<pre>LLVM version: .

--------------
RULE EXECUTION
--------------

install -Dm755 target/release/wasmer /nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/bin/wasmer
for header in lib/c-api/*.h; do install -Dm644 &quot;$header&quot; /nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/include/$(basename $header); done
install -Dm644 lib/c-api/README.md /nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/include/wasmer-README.md
pkgver=$(cargo pkgid --manifest-path lib/c-api/Cargo.toml | sed &#x27;s/^.*wasmer-c-api@//&#x27;) &amp;&amp; \
shortver=&quot;${pkgver%.*}&quot; &amp;&amp; \
majorver=&quot;${shortver%.*}&quot; &amp;&amp; \
install -Dm755 target/release/libwasmer.so &quot;/nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/lib/libwasmer.so.$pkgver&quot; &amp;&amp; \
ln -sf &quot;libwasmer.so.$pkgver&quot; &quot;/nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/lib/libwasmer.so.$shortver&quot; &amp;&amp; \
ln -sf &quot;libwasmer.so.$pkgver&quot; &quot;/nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/lib/libwasmer.so.$majorver&quot; &amp;&amp; \
ln -sf &quot;libwasmer.so.$pkgver&quot; &quot;/nix/store/ckai343wfz8gd0xg47ajfxa7xbjzmfz6-wasmer-7.1.0/lib/libwasmer.so&quot;
install: cannot stat &#x27;target/release/libwasmer.so&#x27;: No such file or directory
make: *** [Makefile:962: install-capi-lib] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wasmer

---

Error logs: `aarch64-darwin`

wasmer
<pre>  cargo:warning=/nix/store/z7zz4h58ymzz8y28szyfsjzyhyby6nih-wasmer-v8-prebuilt-11.9.2/include/cppgc/macros.h:51:1: error: unknown type name &#x27;concept&#x27;
  cargo:warning=   51 | concept IsStackAllocatedType =
  cargo:warning=      | ^
  cargo:warning=/nix/store/z7zz4h58ymzz8y28szyfsjzyhyby6nih-wasmer-v8-prebuilt-11.9.2/include/cppgc/macros.h:52:5: error: use of undeclared identifier &#x27;requires&#x27;
  cargo:warning=   52 |     requires { typename T::IsStackAllocatedTypeMarker; };
  cargo:warning=      |     ^~~~~~~~
  cargo:warning=fatal error: too many errors emitted, stopping now [-ferror-limit=]
  cargo:warning=65 warnings and 20 errors generated.

  exit status: 1
  cargo:warning=ToolExecError: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;clang++&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;--target=arm64-apple-macosx&quot; &quot;-mmacosx-version-min=14.0&quot; &quot;-I&quot; &quot;/nix/store/z7zz4h58ymzz8y28szyfsjzyhyby6nih-wasmer-v8-prebuilt-11.9.2/include&quot; &quot;-I&quot; &quot;/nix/build/nix-9657-3393283968/source/lib/napi/include&quot; &quot;-I&quot; &quot;/nix/build/nix-9657-3393283968/source/lib/napi/v8/src&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-DNAPI_EXTERN=&quot; &quot;-DV8_COMPRESS_POINTERS=1&quot; &quot;-o&quot; &quot;/nix/build/nix-9657-3393283968/source/target/release/build/wasmer-napi-bc2fb54f216afd52/out/a61a0efb84edfa4c-edge_v8_platform.o&quot; &quot;-c&quot; &quot;/nix/build/nix-9657-3393283968/source/lib/napi/v8/src/edge_v8_platform.cc&quot;

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;clang++&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;--target=arm64-apple-macosx&quot; &quot;-mmacosx-version-min=14.0&quot; &quot;-I&quot; &quot;/nix/store/z7zz4h58ymzz8y28szyfsjzyhyby6nih-wasmer-v8-prebuilt-11.9.2/include&quot; &quot;-I&quot; &quot;/nix/build/nix-9657-3393283968/source/lib/napi/include&quot; &quot;-I&quot; &quot;/nix/build/nix-9657-3393283968/source/lib/napi/v8/src&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-DNAPI_EXTERN=&quot; &quot;-DV8_COMPRESS_POINTERS=1&quot; &quot;-o&quot; &quot;/nix/build/nix-9657-3393283968/source/target/release/build/wasmer-napi-bc2fb54f216afd52/out/a61a0efb84edfa4c-edge_v8_platform.o&quot; &quot;-c&quot; &quot;/nix/build/nix-9657-3393283968/source/lib/napi/v8/src/edge_v8_platform.cc&quot;

warning: build failed, waiting for other jobs to finish...
make: *** [Makefile:463: build-wasmer] Error 101</pre>
