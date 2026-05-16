From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslex: 0.1.3 -> 2.0.0
Date: Sat, 16 May 2026 04:44:28 +0000
Message-ID: <520719.patch.0ff68017d31a@nixpkgs.nixlore.dev>
In-Reply-To: <520719@nixpkgs.nixlore.dev>
References: <520719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520719/commits/0ff68017d31ae3d4a9a0d69f04e4a4e95819f8e5
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslex/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/oslex/default.nix b/pkgs/development/python-modules/oslex/default.nix
index 5eeec6baab23..b5f8a215b6aa 100644
--- a/pkgs/development/python-modules/oslex/default.nix
+++ b/pkgs/development/python-modules/oslex/default.nix
@@ -4,18 +4,19 @@
   fetchFromGitHub,
   hatchling,
   mslex,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oslex";
-  version = "0.1.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petamas";
     repo = "oslex";
-    tag = "release/v${version}";
-    hash = "sha256-OcmBtxGS1Cq2kEcxF0Il62LUGbAAcG4lieokr/nK2/4=";
+    tag = "release/v${finalAttrs.version}";
+    hash = "sha256-BTyLL3tb1P8VMGvTgoHGmwvFqf3gOyXOI+YmHuEjrKc=";
   };
 
   build-system = [
@@ -26,6 +27,10 @@ buildPythonPackage rec {
     mslex
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "oslex"
   ];
@@ -36,4 +41,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yzx9 ];
   };
-}
+})
