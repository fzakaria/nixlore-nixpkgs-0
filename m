From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabian.heredia@mtrade.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: remap Darwin libpython debug paths to reduce closure size
Date: Wed, 09 Dec 2026 15:36:12 +0000
Message-ID: <599884.patch.8ea46c68b472@nixpkgs.nixlore.dev>
In-Reply-To: <599884@nixpkgs.nixlore.dev>
References: <599884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599884/commits/8ea46c68b47254a63fb727bf6aa20f56b3a1c927
X-GitHub-Login: fabianhm-cicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CPython 3.14.10 validation (aarch64-darwin, Nix archive sizes)

- Runtime closure 1,366.48 MiB → 139.84 MiB
- Closure reduction 1,226.63 MiB (89.77%)
- Store paths 51 → 16
- Runtime paths removed for Apple SDK, Clang, LLVM, cctools, and ld64

- Standard-library smoke tests passed
- Static C embedding program linked against libpython3.14.a and ran
- LLVM verification passed for all 189 archive members
- SDK and compiler-wrapper hashes absent from the archive
- LLVM debug paths mapped to /usr/src/apple-sdk and /usr/src/clang-wrapper

https://github.com/NixOS/nixpkgs/pull/569465 rewrites store hashes in
the installed static libpython archive. This commit uses Clang's
-fdebug-prefix-map to map the Apple SDK and compiler-wrapper paths
when emitting debug metadata.

Co-authored-by: Fabián Heredia Montiel <fabianherediajr@gmail.com>
Assisted-by: GPT 6.2 Sol
---
 pkgs/development/interpreters/python/cpython/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 5ed4be532cd6..4abbc8843f53 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -89,6 +89,8 @@
     !withMinimalDeps
     && (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.is64bit && stdenv.hostPlatform.isLinux)),
 
+  remapLibpythonDebugPaths ? stdenv.hostPlatform.isDarwin && stdenv.cc.isClang && enableLTO,
+
   # enable asserts to ensure the build remains reproducible
   reproducibleBuild ? false,
 
@@ -596,6 +598,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Ensure that modern platform features are enabled on Darwin in spite of having no version suffix.
     sed -E -i -e 's|Darwin/\[12\]\[0-9\]\.\*|Darwin/*|' configure
   ''
+  + optionalString remapLibpythonDebugPaths ''
+    # SDK and wrapper header paths in the LLVM archive retain the toolchain.
+    export NIX_CFLAGS_COMPILE+=" -fdebug-prefix-map=${stdenv.cc}=/usr/src/clang-wrapper"
+    if [[ -n "''${DEVELOPER_DIR:-}" ]]; then
+      export NIX_CFLAGS_COMPILE+=" -fdebug-prefix-map=$DEVELOPER_DIR=/usr/src/apple-sdk"
+    fi
+  ''
   + optionalString (pythonAtLeast "3.11" && pythonOlder "3.16") ''
     # Also override the auto-detection in `configure`.
     substituteInPlace configure \
