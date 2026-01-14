From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immer: 0.8.1 -> 0.9.1, add passthru.tests
Date: Wed, 14 Jan 2026 08:54:12 +0000
Message-ID: <479977.patch.0783aa8bade9@nixpkgs.nixlore.dev>
In-Reply-To: <479977@nixpkgs.nixlore.dev>
References: <479977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479977/commits/0783aa8bade97684ebe06aafbc5336c46b2a0cd7
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immer/package.nix | 52 +++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/im/immer/package.nix b/pkgs/by-name/im/immer/package.nix
index d2b5caf584ea..e6286f24d358 100644
--- a/pkgs/by-name/im/immer/package.nix
+++ b/pkgs/by-name/im/immer/package.nix
@@ -1,44 +1,62 @@
 {
   lib,
   stdenv,
-  catch2,
+  catch2_3,
   fetchFromGitHub,
   cmake,
+  boehmgc,
+  boost,
+  fmt,
   nix-update-script,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "immer";
-  version = "0.8.1";
+
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "arximboldi";
     repo = "immer";
-    tag = "v${version}";
-    hash = "sha256-Tyj2mNyLhrcFNQEn4xHC8Gz7/jtA4Dnkjtk8AAXJEw8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qrr5mDbPF9cbLi9T2IVAKPN3CkTxffoivvqGNGLdkxE=";
   };
 
-  nativeBuildInputs = [
-    cmake
-  ];
+  nativeBuildInputs = [ cmake ];
 
-  buildInputs = [
-    catch2
-  ];
-
-  strictDeps = true;
+  cmakeFlags = [ (lib.cmakeBool "immer_BUILD_TESTS" finalAttrs.finalPackage.doCheck) ];
 
+  # immer is a header only library
   dontBuild = true;
+  buildInputs = [ ];
   dontUseCmakeBuildDir = true;
 
-  passthru.updateScript = nix-update-script { };
+  doCheck = false;
+
+  strictDeps = true;
+
+  passthru = {
+    tests.test = finalAttrs.finalPackage.overrideAttrs (attrs: {
+      pname = "${attrs.pname}-test";
+      doCheck = true;
+      checkInputs = [
+        catch2_3
+        boehmgc
+        boost
+        fmt
+      ];
+      checkPhase = ''
+        make check
+      '';
+    });
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Postmodern immutable and persistent data structures for C++ — value semantics at scale";
     homepage = "https://sinusoid.es/immer";
-    changelog = "https://github.com/arximboldi/immer/releases/tag/v${version}";
+    changelog = "https://github.com/arximboldi/immer/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [ sifmelcara ];
     platforms = lib.platforms.all;
   };
-}
+})
