From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminusdb: fix build with system jemalloc
Date: Wed, 18 Nov 2026 12:32:40 +0000
Message-ID: <589909.patch.5f21d1201533@nixpkgs.nixlore.dev>
In-Reply-To: <589909@nixpkgs.nixlore.dev>
References: <589909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589909/commits/5f21d12015337c9c72e7640939123dfd3869f7f4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/terminusdb/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
index 784269b521f8..4e50493532f9 100644
--- a/pkgs/by-name/te/terminusdb/package.nix
+++ b/pkgs/by-name/te/terminusdb/package.nix
@@ -10,6 +10,8 @@
   gmp,
   mpfr,
   libmpc,
+  jemalloc,
+  rust-jemalloc-sys,
   protobuf,
   pkg-config,
   callPackage,
@@ -20,6 +22,12 @@ let
   tusVersion = "0.0.16";
   jwt_ioVersion = "1.0.4";
 
+  # The Rust library is dlopen()ed by SWI-Prolog, which fails with initial-exec TLS:
+  # "libjemalloc.so.2: cannot allocate memory in static TLS block"
+  rust-jemalloc-sys' = rust-jemalloc-sys.override {
+    jemalloc = jemalloc.override { disableInitExecTls = true; };
+  };
+
   tus = fetchFromGitHub {
     owner = "terminusdb";
     repo = "tus";
@@ -94,13 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
-    # Fix MAKEFLAGS order in vendored tikv-jemalloc-sys
-    # TODO: remove when tikv-jemalloc-sys 0.6.2+ is released
-    # equivalent to https://github.com/tikv/jemallocator/pull/152
-    substituteInPlace $cargoDepsCopy/*/tikv-jemalloc-sys-*/build.rs \
-      --replace-fail 'format!("{orig_makeflags} {makeflags}")' \
-                     'format!("{makeflags} {orig_makeflags}")'
-
     # Hardcode terminus_home to a Nix store path that will exist both
     # at compile time (via the symlink in preBuild) and at runtime.
     substituteInPlace src/load_paths.pl \
@@ -124,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     mpfr
     libmpc
+    rust-jemalloc-sys'
   ];
 
   env = {
