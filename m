From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusesoc: 2.4.6 -> 2.4.7
Date: Mon, 05 Oct 2026 00:53:17 +0000
Message-ID: <570336.patch.08148ad23faf@nixpkgs.nixlore.dev>
In-Reply-To: <570336@nixpkgs.nixlore.dev>
References: <570336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570336/commits/08148ad23faf23fbaf42da612346f88eedbc87ca
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fusesoc/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fusesoc/package.nix b/pkgs/by-name/fu/fusesoc/package.nix
index b290696587af..7685522dd984 100644
--- a/pkgs/by-name/fu/fusesoc/package.nix
+++ b/pkgs/by-name/fu/fusesoc/package.nix
@@ -12,12 +12,12 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fusesoc";
-  version = "2.4.6";
+  version = "2.4.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-d04DFtV71CkrvX51x19cl0KSn2yOCMmYWGRv3AED8Xw=";
+    hash = "sha256-8QI95XUkZgtZJv7GgHrw7eywRBiRjjmhUiTIOFVUaJQ=";
   };
 
   build-system = with python3Packages; [
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     simplesat
     fastjsonschema
     argcomplete
+    pydantic
   ];
 
   nativeCheckInputs = [
@@ -70,7 +71,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     homepage = "https://github.com/olofk/fusesoc";
     description = "Package manager and build tools for HDL code";
-    maintainers = with lib.maintainers; [ VZstless ];
+    maintainers = with lib.maintainers; [
+      VZstless
+      evanwporter
+    ];
     license = lib.licenses.bsd2;
     mainProgram = "fusesoc";
   };
