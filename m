From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] aws-lc: enable go and perl
Date: Sat, 31 Oct 2026 21:26:36 +0000
Message-ID: <581545.patch.54aa296077e9@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545/commits/54aa296077e9e6b468c1efe1f61a9d77bf476127
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs the full test suite.

Co-authored-by: whispers <whispersofthedawn@duck.com>
---
 pkgs/by-name/aw/aws-lc/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index a01994a7dd88..98c3d92116b6 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -2,11 +2,15 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  buildGoModule,
   cmake,
   ninja,
+  go,
+  perl,
   rust-bindgen,
   testers,
   nix-update-script,
+  writableTmpDirAsHomeHook,
   useSharedLibraries ? !stdenv.hostPlatform.isStatic,
   withRustBindings ? true,
 }:
@@ -31,17 +35,28 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    writableTmpDirAsHomeHook
     cmake
     ninja
+    go
+    perl
   ]
   ++ lib.optionals withRustBindings [
     rust-bindgen
   ];
 
+  goDeps =
+    (buildGoModule {
+      inherit (finalAttrs) pname version src;
+      vendorHash = "sha256-495bUr3Cuo7kuhuNLMVhrVg9NXTAXyFmnXRmBrCHovA=";
+    }).goModules;
+
+  preConfigure = ''
+    ln -s ${finalAttrs.goDeps} vendor
+  '';
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
-    (lib.cmakeBool "DISABLE_GO" true)
-    (lib.cmakeBool "DISABLE_PERL" true)
     (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
   ]
   ++ lib.optionals stdenv.cc.isGNU [
@@ -50,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
-  checkTarget = "run_minimal_tests";
+  checkTarget = "run_tests";
 
   postInstall = ''
     moveToOutput lib/crypto/cmake "$dev"
