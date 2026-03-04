From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] python313Packages.aranet4: 2.5.1 -> 2.6.0
Date: Wed, 04 Mar 2026 01:57:33 +0000
Message-ID: <496442.patch.9811124c96b8@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/9811124c96b851e7f16c7adc3a9a2f931ff9db6b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Anrijs/Aranet4-Python/releases/tag/v2.6.0
---
 .../python-modules/aranet4/default.nix          | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/aranet4/default.nix b/pkgs/development/python-modules/aranet4/default.nix
index 4977c5269e2e..87c862c8fa76 100644
--- a/pkgs/development/python-modules/aranet4/default.nix
+++ b/pkgs/development/python-modules/aranet4/default.nix
@@ -3,7 +3,6 @@
   bleak,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   requests,
   setuptools,
@@ -11,25 +10,16 @@
 
 buildPythonPackage rec {
   pname = "aranet4";
-  version = "2.5.1";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Anrijs";
     repo = "Aranet4-Python";
     tag = "v${version}";
-    hash = "sha256-/FBrP4aceIX9dcZmm+k13PSAPuK4SQenjWqOAFPSvL8=";
+    hash = "sha256-9dVa2RCsA+cs0fA8rLaOnikedEDz6fSfQ1tfAV0A7Eo=";
   };
 
-  patches = [
-    # https://github.com/Anrijs/Aranet4-Python/pull/62
-    (fetchpatch {
-      name = "fix-for-failing-test-with-bleak-1.1.0.patch";
-      url = "https://github.com/Anrijs/Aranet4-Python/pull/62/commits/0117633682050c77cd00ead1bce93375367d7a3c.patch";
-      hash = "sha256-S4Di6bKbapCpDdOIy4sSiG9dO7OZq5ixjjK+ux4EEp0=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -49,7 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interact with Aranet4 devices";
     homepage = "https://github.com/Anrijs/Aranet4-Python";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/Anrijs/Aranet4-Python/releases/tag/v${version}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "aranetctl";
   };
