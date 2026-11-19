From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminusdb: fix build with system jemalloc
Date: Thu, 19 Nov 2026 15:14:28 +0000
Message-ID: <590492.patch.527c403fcd16@nixpkgs.nixlore.dev>
In-Reply-To: <590492@nixpkgs.nixlore.dev>
References: <590492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590492/commits/527c403fcd162e0133f544c583744cd3cb7cd45e
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
Co-authored-by: Daniel Patrick Fahey <dpf@helmcontrol.ltd>
Assisted-by: OpenCode(2.3.2)/ses_e0c9ba668ffeTjSpF5849CxuCa:openai/gpt-6.2-sol-fast
---
 pkgs/by-name/te/terminusdb/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
index 784269b521f8..62b6d3244cd1 100644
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
@@ -20,6 +22,13 @@ let
   tusVersion = "0.0.16";
   jwt_ioVersion = "1.0.4";
 
+  # The Rust library is dlopen()ed by SWI-Prolog, which fails with initial-exec TLS:
+  # "libjemalloc.so.2: cannot allocate memory in static TLS block"
+  rust-jemalloc-sys' = rust-jemalloc-sys.override {
+    jemalloc = jemalloc.override { disableInitExecTls = true; };
+    static = true;
+  };
+
   tus = fetchFromGitHub {
     owner = "terminusdb";
     repo = "tus";
@@ -94,13 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -124,6 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     mpfr
     libmpc
+    rust-jemalloc-sys'
   ];
 
   env = {
