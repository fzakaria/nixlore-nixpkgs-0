From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resvg: generate pkg-config file
Date: Tue, 03 Nov 2026 13:37:56 +0000
Message-ID: <582684.patch.e9d034ebfa2c@nixpkgs.nixlore.dev>
In-Reply-To: <582684@nixpkgs.nixlore.dev>
References: <582684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582684/commits/e9d034ebfa2c4e581ca67bea6f260b2e223cd993
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resvg/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/re/resvg/package.nix b/pkgs/by-name/re/resvg/package.nix
index b9c6dae16700..27fd469f1efd 100644
--- a/pkgs/by-name/re/resvg/package.nix
+++ b/pkgs/by-name/re/resvg/package.nix
@@ -2,6 +2,11 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  buildPackages,
+  cargo-c,
+  stdenv,
+  testers,
+  validatePkgConfig,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,10 +28,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=usvg"
   ];
 
+  nativeBuildInputs = [
+    cargo-c
+    validatePkgConfig
+  ];
+
+  postBuild = ''
+    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p resvg-capi \
+      -j $NIX_BUILD_CORES \
+      --frozen \
+      --release \
+      --prefix=$out \
+      --target=${stdenv.hostPlatform.rust.rustcTarget}
+  '';
+
   postInstall = ''
+    ${buildPackages.rust.envVars.setEnv} cargo cinstall -p resvg-capi \
+      -j $NIX_BUILD_CORES \
+      --frozen \
+      --release \
+      --prefix=$out \
+      --target=${stdenv.hostPlatform.rust.rustcTarget}
+
     install -Dm644 -t $out/include crates/c-api/*.h
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "SVG rendering library";
     homepage = "https://github.com/linebender/resvg";
@@ -39,5 +67,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ];
     maintainers = [ lib.maintainers.jopejoe1 ];
     mainProgram = "resvg";
+    pkgConfigModules = [ "resvg" ];
   };
 })
