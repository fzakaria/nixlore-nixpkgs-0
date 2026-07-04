From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.pyipma: 3.0.9 -> 3.0.10
Date: Sat, 04 Jul 2026 22:49:59 +0000
Message-ID: <538525.patch.f9eb1857548c@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/f9eb1857548c7a7c9a8e4db3d5e3e46d8ee1a258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dgomes/pyipma/releases/tag/v3.0.10
---
 .../python-modules/pyipma/default.nix           | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyipma/default.nix b/pkgs/development/python-modules/pyipma/default.nix
index 628254991592..a37899a50f7d 100644
--- a/pkgs/development/python-modules/pyipma/default.nix
+++ b/pkgs/development/python-modules/pyipma/default.nix
@@ -12,16 +12,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyipma";
-  version = "3.0.9";
+  version = "3.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgomes";
     repo = "pyipma";
-    tag = version;
-    hash = "sha256-1EUOkNwNoZQEetJ5v6httas0S0a3bHLv/lDRXQsT/Ds=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f1V+8So8TmR9Cu2fjD3B7EqeJd9e1G9cgCNytGul2Eo=";
   };
 
   build-system = [ setuptools ];
@@ -41,6 +41,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyipma" ];
 
+  disabledTests = [
+    # Test requires network access
+    "test_retrieve_returns_json_response_from_api"
+  ];
+
   disabledTestPaths = [
     # Tests require network access
     "tests/test_auxiliar.py"
@@ -51,8 +56,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to retrieve information from Instituto Português do Mar e Atmosfera";
     homepage = "https://github.com/dgomes/pyipma";
-    changelog = "https://github.com/dgomes/pyipma/releases/tag/${src.tag}";
+    changelog = "https://github.com/dgomes/pyipma/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
