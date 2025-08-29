From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Fri, 29 Aug 2025 19:10:07 +0000
Message-ID: <437042.c3237959444@nixpkgs.nixlore.dev>
In-Reply-To: <437042@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#issuecomment-3237959444
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437042`
Commit: `3046f7476fec79af273647587a633853c83c913b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clipcat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clipcat

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- clipcat

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- clipcat

---

Error logs: `x86_64-darwin`

clipcat
<pre>  CFLAGS = None
  cargo:warning=Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx11.3 != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1GJ400F5SVLJT/Cocoa-347Q6EPWJUL66.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1GJ400F5SVLJT/CoreServices-11UHQZLGCKU7T.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1GJ400F5SVLJT/Foundation-1B5048SJTRV5R.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/1GJ400F5SVLJT/ObjectiveC-1ERBLMZAYVCM3.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/a1bgawmhzc80g78941xr0f0ba37514l2-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "--target=x86_64-apple-macosx11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/private/tmp/nix-build-clipcat-0.21.0.drv-0/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-2d58fab4de2e5ce6/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m" with args cc did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>

---

Error logs: `aarch64-darwin`

clipcat
<pre>  CFLAGS = None
  cargo:warning=Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target arm64-apple-macosx11.3 != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/31131LR3SRO26/Cocoa-1XZ0IH2XDMKYW.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/31131LR3SRO26/CoreServices-3A5GKAJYB8VAE.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/31131LR3SRO26/Foundation-1QE0QPSSPU6EN.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/31131LR3SRO26/ObjectiveC-YQYS19UXIXTZ.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: Command env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/k4mvgh65zn6xb4f6zs9kypz4lq8sgmk3-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "--target=arm64-apple-macosx11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/private/tmp/nix-build-clipcat-0.21.0.drv-1/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-4ce44782675765a9/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m" with args cc did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...</pre>
