From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] python3Packages.scippneutron: 26.6.0 -> 26.7.0
Date: Sat, 13 Jun 2026 22:24:07 +0000
Message-ID: <531490.patch.4e85e4add9e9@nixpkgs.nixlore.dev>
In-Reply-To: <531490@nixpkgs.nixlore.dev>
References: <531490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531490/commits/4e85e4add9e9643417f0cd2d27b985a35a12aeb1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/scippneutron/compare/26.6.0...26.7.0

Changelog: https://github.com/scipp/scippneutron/releases/tag/26.7.0
---
 pkgs/development/python-modules/scippneutron/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scippneutron/default.nix b/pkgs/development/python-modules/scippneutron/default.nix
index 67379dc882ad..a225cf80ef11 100644
--- a/pkgs/development/python-modules/scippneutron/default.nix
+++ b/pkgs/development/python-modules/scippneutron/default.nix
@@ -22,6 +22,7 @@
 
   # tests
   pytestCheckHook,
+  anywidget,
   pooch,
   hypothesis,
   ipykernel,
@@ -37,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scippneutron";
-  version = "26.6.0";
+  version = "26.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scipp";
     repo = "scippneutron";
     tag = finalAttrs.version;
-    hash = "sha256-ZhQVOUX2LcoLtAvAos7CWfVHKfqIWtIsXeYAPbUZTV0=";
+    hash = "sha256-a/d2TLqrCgUknZ6wIPQRvL/X6v96ZBuL1HjChASeci8=";
   };
 
   build-system = [
@@ -69,6 +70,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    anywidget
     hypothesis
     ipykernel
     ipympl
@@ -80,7 +82,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   env = {
-    # See: https://github.com/scipp/scippneutron/blob/26.6.0/src/scippneutron/data/__init__.py
+    # See: https://github.com/scipp/scippneutron/blob/26.7.0/src/scippneutron/data/__init__.py
     SCIPPNEUTRON_DATA_DIR =
       let
         # NOTE this might be changed by upstream in the future.
