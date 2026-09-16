From: "Rutwik Shrikant" <rutwik1221@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.efficient-apriori: replaced fetchPypi with fetchFomGitHub
Date: Wed, 16 Sep 2026 06:28:26 +0000
Message-ID: <563786.patch.649cf125b850@nixpkgs.nixlore.dev>
In-Reply-To: <563786@nixpkgs.nixlore.dev>
References: <563786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563786/commits/649cf125b850a6ca14a9ef7c830eb44572dfa30c
X-GitHub-Login: rutwik1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../efficient-apriori/default.nix             | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/efficient-apriori/default.nix b/pkgs/development/python-modules/efficient-apriori/default.nix
index 55a91a1484ee..df406ad3972a 100644
--- a/pkgs/development/python-modules/efficient-apriori/default.nix
+++ b/pkgs/development/python-modules/efficient-apriori/default.nix
@@ -1,34 +1,45 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
+  nix-update-script,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "efficient-apriori";
   version = "2.0.6";
-
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "efficient_apriori";
-    inherit version;
-    hash = "sha256-WtjOS0+K7lPMDvmagEFFBxvYvdZS/ft4zfLkODG6rW4=";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tommyod";
+    repo = "Efficient-Apriori";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mWuSEAYxonIv/E703JFYE+ptPXMYKaK3gcRl9xVUic0=";
   };
 
   build-system = [
     setuptools
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "efficient_apriori"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "An efficient Python implementation of the Apriori algorithm";
     homepage = "https://github.com/tommyod/Efficient-Apriori";
+    changelog = "https://github.com/tommyod/Efficient-Apriori/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ rutwik1221 ];
   };
-}
+})
