From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] spotify-player: 0.20.5 -> 0.21.0
Date: Tue, 02 Sep 2025 15:50:00 +0000
Message-ID: <439596.c3245903747@nixpkgs.nixlore.dev>
In-Reply-To: <439596@nixpkgs.nixlore.dev>
References: <439596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439596#issuecomment-3245903747
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439596`
Commit: `e82179b67c2ac1489f96433d14a88889c9cf672b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spotify-player

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spotify-player

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- spotify-player

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- spotify-player

---

Error logs: `x86_64-darwin`

spotify-player
<pre>  CFLAGS_x86_64-apple-darwin = None
  CARGO_ENCODED_RUSTFLAGS = Some(-Ctarget-feature=-crt-static)
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/IJ7IA58N93EH/Cocoa-37RO1B0HXFWTS.pcm': 'No such file or directory'
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
  cargo:warning=    1 | #import <Cocoa/Cocoa.h>
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/IJ7IA58N93EH/CoreServices-2DZGX0CTK59J9.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/IJ7IA58N93EH/Foundation-17S4HMNNTBPUS.pcm': 'No such file or directory'
  cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/IJ7IA58N93EH/ObjectiveC-2E9UATLYS90UR.pcm': 'No such file or directory'
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL="C" "/nix/store/p904xvk873s2jazldrrlrb96mrd3i8fd-clang-wrapper-19.1.7/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-gdwarf-2" "-fno-omit-frame-pointer" "-m64" "--target=x86_64-apple-macosx" "-mmacosx-version-min=11.3" "-Wall" "-Wextra" "-fmodules" "-Wno-deprecated-declarations" "-mmacos-version-min=11.3" "-o" "/private/tmp/nix-build-spotify-player-0.21.0.drv-1/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-c25528c2dda1716a/out/54532c69c7c8f551-notify.o" "-c" "objc/notify.m"

warning: build failed, waiting for other jobs to finish...</pre>

---

x86_64-darwin seems to be a regression.

(building again, hopefully it is just flaky)
