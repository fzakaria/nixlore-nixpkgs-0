From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.14.0 -> 2.15.1
Date: Mon, 09 Nov 2026 10:06:00 +0000
Message-ID: <561222.c6737342620@nixpkgs.nixlore.dev>
In-Reply-To: <561222@nixpkgs.nixlore.dev>
References: <561222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561222#issuecomment-6737342620
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561222`
Commit: `5248d323f0870e633df0e23754b976bfacde8d5a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- fishnet

---

fishnet
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (1192) panicked at /build/fishnet-2.15.1-vendor/source-registry-0/zstd-sys-2.1.2+zstd.1.5.7/build.rs:231:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

Seems related to https://github.com/NixOS/nixpkgs/pull/585246, not sure what I'm missing
