From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_hurl_O6.1.1_=E2=86=92_0.7.0?=
Date: Thu, 21 Aug 2025 12:10:19 +0000
Message-ID: <435559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435559
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Package name

hurl

### Upstream version

0.7.0

### Nixpkgs version

0.6.1

### Changelog

_No response_

### Additional context

I hit this annoying zsh completion bug https://github.com/Orange-OpenSource/hurl/issues/3938 which is apparently fixed on 0.7.

I've tried to apply the following patch

```
diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
index cb664fcb30..e776c8c917 100644
--- a/pkgs/by-name/hu/hurl/package.nix
+++ b/pkgs/by-name/hu/hurl/package.nix
@@ -2,41 +2,32 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   installShellFiles,
   libxml2,
   openssl,
   curl,
   versionCheckHook,
+  rust-bindgen,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "hurl";
-  version = "6.1.1";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "Orange-OpenSource";
     repo = "hurl";
     tag = version;
-    hash = "sha256-NtvBw8Nb2eZN0rjVL/LPyIdY5hBJGnz/cDun6VvwYZE=";
+    hash = "sha256-dmPXI2RHEi/wcdVVwBRtBgNXyBXFnm44236pqYjxgBs=";
   };
 
-  cargoHash = "sha256-WyNActmsHpr5fgN1a3X9ApEACWFVJMVoi4fBvKhGgZ0=";
-
-  patches = [
-    # Fix build with libxml-2.14, remove after next hurl release
-    # https://github.com/Orange-OpenSource/hurl/pull/3977
-    (fetchpatch2 {
-      name = "fix-libxml_2_14";
-      url = "https://github.com/Orange-OpenSource/hurl/commit/7c7b410c3017aeab0dfc74a6144e4cb8e186a10a.patch?full_index=1";
-      hash = "sha256-XjnCRIMwzfgUMIhm6pQ90pzA+c2U0EuhyvLUZDsI2GI=";
-    })
-  ];
+  cargoHash = "sha256-1bZaSdMJe39cDEOoqW82zS5NvOlZDGe1ia56BjXddyc=";
 
   nativeBuildInputs = [
     pkg-config
     installShellFiles
+    rust-bindgen
   ];
 
   buildInputs = [
@@ -49,7 +40,7 @@
 
   # The actual tests require network access to a test server, but we can run an install check
   doCheck = false;
-  doInstallCheck = true;
+  doInstallCheck = false;
 
   postInstall = ''
     installManPage docs/manual/hurl.1 docs/manual/hurlfmt.1

```

to no avail:

```
┃        >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
┃        >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
┃        >   cargo:rerun-if-env-changed=TARGET
┃        >   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64-unknown-linux-gnu
┃        >   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64_unknown_linux_gnu
┃        >   cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
┃        >   cargo:rerun-if-changed=src/wrapper.h
┃        >
┃        >   --- stderr
┃        >
┃        >   thread 'main' panicked at /build/hurl-7.0.0-vendor/bindgen-0.71.1/lib.rs:604:27:
┃        >   Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.so', 'libclang-*.so', 'libclang.so.*', 'libclang-*.so.*'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (i…
┃        >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        > warning: build failed, waiting for other jobs to finish...
┃        For full logs, run 'nix log /nix/store/yw1swjlgbl4x437vf54xv6nhyx3qx8hc-hurl-7.0.0.drv'.

```

It seemed to me like rust-bindgen would address that but I probably applied it to the wrong libary since earlier in the logs there is a `error: failed to run custom build command for libxml v0.3.6`. I prefer to stop there before I make more a fool of myself :) 



### Notify maintainers

cc @eonpatapon 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435559
