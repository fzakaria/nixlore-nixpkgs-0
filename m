From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gersemi: 0.23.2 -> 0.28.0
Date: Mon, 27 Jul 2026 15:30:50 +0000
Message-ID: <546340.patch.3f3a7e277df5@nixpkgs.nixlore.dev>
In-Reply-To: <546340@nixpkgs.nixlore.dev>
References: <546340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546340/commits/3f3a7e277df5caa8a2ec10537139db5ee2c6510e
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added a Rust extension module (setuptools-rust) in this range, so the bump also wires cargoDeps (fetchCargoVendor; nested lockfile at gersemi/rust-backend) + cargoRoot, and adds meta.changelog.

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/ge/gersemi/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gersemi/package.nix b/pkgs/by-name/ge/gersemi/package.nix
index b0e39baf439b..a3c01b42aae7 100644
--- a/pkgs/by-name/ge/gersemi/package.nix
+++ b/pkgs/by-name/ge/gersemi/package.nix
@@ -2,22 +2,39 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  cargo,
+  rustPlatform,
+  rustc,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gersemi";
-  version = "0.23.2";
+  version = "0.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlankSpruce";
     repo = "gersemi";
     tag = finalAttrs.version;
-    hash = "sha256-sXgu3KscRi/3Myg/4jarMZ4W7/CaQTmyxxbcu8/0o6Y=";
+    hash = "sha256-92R+jSsE9icZgeNXcPyagZtL4jZNLh2EMCMofM5FFsU=";
   };
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src pname version;
+    sourceRoot = "${finalAttrs.src.name}/gersemi/rust-backend";
+    hash = "sha256-2ukdpS5oNDE9kf0zFrPXyh+6zA/l0ByUhb71xhJJ8nA=";
+  };
+
+  cargoRoot = "gersemi/rust-backend";
+
+  nativeBuildInputs = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustc
+  ];
+
   build-system = with python3Packages; [
-    setuptools
+    setuptools-rust
   ];
 
   dependencies = with python3Packages; [
@@ -30,6 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Formatter to make your CMake code the real treasure";
     homepage = "https://github.com/BlankSpruce/gersemi";
+    changelog = "https://github.com/BlankSpruce/gersemi/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ xeals ];
     mainProgram = "gersemi";
