From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spade: fix build with system libs
Date: Sat, 07 Nov 2026 23:27:34 +0000
Message-ID: <584665.c6714454329@nixpkgs.nixlore.dev>
In-Reply-To: <584665@nixpkgs.nixlore.dev>
References: <584665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584665#issuecomment-6714454329
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584665`
Commit: `9fe4dfca61e0eee13c166d0b28085cad22f13611`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- swim

  ✅ 1 package built:

- spade

---

swim
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (944) panicked at /build/swim-0.20.0-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
