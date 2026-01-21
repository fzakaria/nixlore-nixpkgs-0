From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu-lint: init at 0.1.1
Date: Wed, 21 Jan 2026 15:19:19 +0000
Message-ID: <481302.r3687796158@nixpkgs.nixlore.dev>
In-Reply-To: <481302@nixpkgs.nixlore.dev>
References: <481302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481302#pullrequestreview-3687796158
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, except for the Darwin build results. While setting `meta.broken` for Darwin is an option, I found that the following change allows the build to complete successfully on that platform.
```diff
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    # Avoids "couldn't find any valid shared libraries matching: ['libclang.dylib']" error on darwin in sandbox mode.
+    rustPlatform.bindgenHook
+  ];
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481302`
Commit: `50c4bdce37973f00791dfe101cabd6470ef5285b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nu-lint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nu-lint

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nu-lint

---

Error logs: `x86_64-darwin`

nu-lint
<pre>   Compiling rustc-demangle v0.1.26
   Compiling sys-locale v0.3.2
   Compiling ref-cast v1.0.25
   Compiling erased-serde v0.4.9
   Compiling objc2-io-kit v0.3.2
   Compiling backtrace v0.3.76
   Compiling nu-utils v0.109.1
   Compiling dirs-sys v0.5.0
   Compiling cc v1.2.52
   Compiling unic-langid v0.9.6
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-45561-3570528603/source/target/release/build/libproc-7c46d3c53fca874d/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (142902) panicked at /nix/var/nix/builds/nix-45561-3570528603/nu-lint-0.0.131-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nu-lint

---

Error logs: `aarch64-darwin`

nu-lint
<pre>   Compiling sys-locale v0.3.2
   Compiling erased-serde v0.4.9
   Compiling owo-colors v4.2.3
   Compiling option-ext v0.2.0
   Compiling dirs-sys v0.5.0
   Compiling nu-utils v0.109.1
   Compiling objc2-io-kit v0.3.2
   Compiling backtrace v0.3.76
   Compiling cc v1.2.52
   Compiling unic-langid v0.9.6
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/var/nix/builds/nix-5082-2259468487/source/target/release/build/libproc-eb7fcc06d822c1b3/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; (55216) panicked at /nix/var/nix/builds/nix-5082-2259468487/nu-lint-0.0.131-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
