From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlite: fix cross-musl testrunner
Date: Wed, 25 Nov 2026 11:25:55 +0000
Message-ID: <592996.patch.be8fec8149f2@nixpkgs.nixlore.dev>
In-Reply-To: <592996@nixpkgs.nixlore.dev>
References: <592996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996/commits/be8fec8149f200e1afcdbdc8618b50f5ef97896e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Neon
---
 pkgs/development/libraries/sqlite/default.nix | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index c92f93d34e06..4fe324c72a2e 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -110,7 +110,19 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         'if {[clang_sanitize_address]==0} {' \
         'if {0 && [clang_sanitize_address]==0} {'
-  '';
+  ''
+  +
+    lib.optionalString
+      (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform && !stdenv.hostPlatform.isStatic)
+      ''
+        substituteInPlace test/testrunner_data.tcl \
+          --replace-fail \
+            'set tcldir [::tcl::pkgconfig get libdir,install]' \
+            'set tcldir "${lib.getLib tcl}/lib"' \
+          --replace-fail \
+            '\$SRCDIR/configure --with-tcl=\$TCLDIR $configOpts' \
+            '\$SRCDIR/configure --host=${stdenv.hostPlatform.config} --with-tcl=\$TCLDIR --with-tclsh=${lib.getExe' buildPackages.tcl "tclsh"} $configOpts'
+      '';
 
   buildInputs = [
     zlib
@@ -183,6 +195,10 @@ stdenv.mkDerivation (finalAttrs: {
     echo ""
     echo "NIX_CFLAGS_COMPILE = $NIX_CFLAGS_COMPILE"
     echo ""
+  ''
+  + lib.optionalString stdenv.hostPlatform.isMusl ''
+    # musl's default 128 KiB thread stack overflows in multi-threaded debug tests (e.g. notify2.test)
+    export NIX_LDFLAGS="$NIX_LDFLAGS -z stack-size=2097152"
   '';
 
   postInstall = ''
@@ -198,7 +214,9 @@ stdenv.mkDerivation (finalAttrs: {
   checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
   # Neither GCC's libsanitizer nor compiler-rt's sanitizers are built for
   # musl, so the fuzzcheck-asan and fuzzcheck-ubsan programs cannot be linked.
-  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [ "TSTRNNR_OPTS=~fuzzcheck-%san" ];
+  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [
+    "TSTRNNR_OPTS=~fuzzcheck-%san"
+  ];
 
   passthru = {
     tests = {
