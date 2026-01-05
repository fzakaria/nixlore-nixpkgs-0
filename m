From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: fix cmake files generation
Date: Mon, 05 Jan 2026 20:06:32 +0000
Message-ID: <477258.patch.df2ddc265913@nixpkgs.nixlore.dev>
In-Reply-To: <477258@nixpkgs.nixlore.dev>
References: <477258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477258/commits/df2ddc2659134631fb85cbde5dc2e51519e005bf
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openssl/default.nix | 27 +++++++++----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 32040cd5dd15..6bd6fda139a0 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -103,6 +103,11 @@ let
           ''
       + lib.optionalString stdenv.hostPlatform.isCygwin ''
         rm test/recipes/01-test_symbol_presence.t
+      ''
+      # https://github.com/openssl/openssl/issues/29552
+      + lib.optionalString (lib.versionAtLeast version "3.3.0") ''
+        substituteInPlace exporters/build.info \
+          --replace-fail 'include' '${placeholder "dev"}/include'
       '';
 
       outputs = [
@@ -361,20 +366,14 @@ let
 
       allowedImpureDLLs = [ "CRYPT32.dll" ];
 
-      postFixup =
-        lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-          # Check to make sure the main output and the static runtime dependencies
-          # don't depend on perl
-          if grep -r '${buildPackages.perl}' $out $etc; then
-            echo "Found an erroneous dependency on perl ^^^" >&2
-            exit 1
-          fi
-        ''
-        + lib.optionalString (lib.versionAtLeast version "3.3.0") ''
-          # cleanup cmake helpers for now (for OpenSSL >= 3.3), only rely on pkg-config.
-          # pkg-config gets its paths fixed correctly
-          rm -rf $dev/lib/cmake
-        '';
+      postFixup = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+        # Check to make sure the main output and the static runtime dependencies
+        # don't depend on perl
+        if grep -r '${buildPackages.perl}' $out $etc; then
+          echo "Found an erroneous dependency on perl ^^^" >&2
+          exit 1
+        fi
+      '';
 
       passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
