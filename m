From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rclip: cleanup, add "coremltools" to pythonRemoveDeps on darwin
Date: Tue, 01 Sep 2026 14:18:53 +0000
Message-ID: <558819.patch.6eec0c24a281@nixpkgs.nixlore.dev>
In-Reply-To: <558819@nixpkgs.nixlore.dev>
References: <558819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558819/commits/6eec0c24a2813ece7caebbc56d53d7d973cb651b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclip/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
index 5ece56be8332..80826986a804 100644
--- a/pkgs/by-name/rc/rclip/package.nix
+++ b/pkgs/by-name/rc/rclip/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   fetchpatch,
@@ -9,6 +10,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rclip";
   version = "3.3.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yurijmikhalevich";
@@ -36,6 +38,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
     uv-build
   ];
 
+  pythonRelaxDeps = [
+    "numpy"
+    "pillow"
+    "rawpy"
+    "regex"
+  ];
+  pythonRemoveDeps = lib.optionals stdenv.hostPlatform.isDarwin [
+    # unpackaged
+    "coremltools"
+  ];
   dependencies = with python3Packages; [
     ftfy
     huggingface-hub
@@ -49,13 +61,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rawpy
   ];
 
-  pythonRelaxDeps = [
-    "numpy"
-    "pillow"
-    "rawpy"
-    "regex"
-  ];
-
   pythonImportsCheck = [ "rclip" ];
 
   nativeCheckInputs = [
