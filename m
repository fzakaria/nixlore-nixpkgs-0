From: =?utf-8?q?M=C3=A1rk_S=C3=A1gi-Kaz=C3=A1r?= <mark.sagikazar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restate: fix build with glibc 2.44 and on darwin
Date: Thu, 15 Oct 2026 00:31:46 +0000
Message-ID: <574205.patch.24ee36470fee@nixpkgs.nixlore.dev>
In-Reply-To: <574205@nixpkgs.nixlore.dev>
References: <574205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574205/commits/24ee36470fee5e675b815e457b89baa651618508
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- krb5-src fails on Linux because glibc's C23 const-preserving strchr
  trips its -Werror=discarded-qualifiers.
- krb5-src needs mig on darwin to generate its KCM RPC stubs.
- Only pass -std=gnu17 to GCC: clang rejects it for C++ sources
  (rocksdb, protobuf-src) and already defaults to gnu17.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/restate/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index a8bf44cc4bec..69d47c8fdace 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -7,6 +7,7 @@
 
   # nativeBuildInputs
   cmake,
+  darwin,
   openssl,
   perl,
   pkg-config,
@@ -78,9 +79,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Have to be set to dynamically link librdkafka
     CARGO_FEATURE_DYNAMIC_LINKING = 1;
 
-    # krb5-src contains K&R-style C code incompatible with GCC 14's default C23 standard;
-    # tikv-jemalloc-sys has a strerror_r return type mismatch (-Wint-conversion)
-    NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-error=int-conversion";
+    NIX_CFLAGS_COMPILE = toString (
+      # tikv-jemalloc-sys has a strerror_r return type mismatch (-Wint-conversion)
+      [ "-Wno-error=int-conversion" ]
+      # krb5-src contains K&R-style C code incompatible with GCC's default C23 standard,
+      # and glibc's const-preserving strchr trips its -Werror=discarded-qualifiers.
+      # Clang already defaults to gnu17 and rejects -std=gnu17 for C++ sources.
+      ++ lib.optionals stdenv.cc.isGNU [
+        "-std=gnu17"
+        "-Wno-error=discarded-qualifiers"
+      ]
+    );
   };
 
   nativeBuildInputs = [
@@ -89,6 +98,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     perl
     pkg-config
     rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # krb5-src needs mig to generate its KCM RPC stubs
+    darwin.bootstrap_cmds
   ];
 
   buildInputs = [
