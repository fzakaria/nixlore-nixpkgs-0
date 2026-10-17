From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.giturlparse: migrate to finalAttrs
Date: Sat, 17 Oct 2026 06:47:34 +0000
Message-ID: <575147.patch.1bb96bfdca82@nixpkgs.nixlore.dev>
In-Reply-To: <575147@nixpkgs.nixlore.dev>
References: <575147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575147/commits/1bb96bfdca82bb7cac341aa1f3178328b3be9c72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giturlparse/default.nix     | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
index 45bd758e9c38..5282101c59a4 100644
--- a/pkgs/development/python-modules/giturlparse/default.nix
+++ b/pkgs/development/python-modules/giturlparse/default.nix
@@ -1,11 +1,12 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
   setuptools,
   unittestCheckHook,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "giturlparse";
   version = "0.16.0";
   pyproject = true;
@@ -13,16 +14,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nephila";
     repo = "giturlparse";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-EzybKpff9u4axubSbFR/knSVYtOoz7Ls9rAjMohWP8k=";
   };
 
-  build-system = [
-    setuptools
-  ];
-  nativeCheckInputs = [
-    unittestCheckHook
-  ];
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "giturlparse" ];
 
@@ -32,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ yajo ];
   };
-}
+})
