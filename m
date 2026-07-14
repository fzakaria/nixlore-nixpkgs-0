From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textacy: fix build
Date: Tue, 14 Jul 2026 15:17:58 +0000
Message-ID: <541837.patch.68dd877e3d3f@nixpkgs.nixlore.dev>
In-Reply-To: <541837@nixpkgs.nixlore.dev>
References: <541837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541837/commits/68dd877e3d3f28ab211d1d10beec3df5a813e386
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textacy/default.nix        | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/textacy/default.nix b/pkgs/development/python-modules/textacy/default.nix
index 4fbaf9486083..651bee904baa 100644
--- a/pkgs/development/python-modules/textacy/default.nix
+++ b/pkgs/development/python-modules/textacy/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
   cachetools,
   cytoolz,
   fetchPypi,
@@ -10,7 +12,6 @@
   matplotlib,
   networkx,
   numpy,
-  pyemd,
   pyphen,
   pytestCheckHook,
   requests,
@@ -20,26 +21,29 @@
   tqdm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "textacy";
   version = "0.13.0";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-a+AkSMCPx9fE7fhSiQBuOaSlPvdHIB/yS2dcZS9AxoY=";
+  src = fetchFromGitHub {
+    owner = "chartbeat-labs";
+    repo = "textacy";
+    tag = finalAttrs.version;
+    hash = "sha256-QVxC9oV1X5ifQ9VVYissppni1A8LACz/FVgaoG5/GFU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cachetools
     cytoolz
     floret
     jellyfish
     joblib
-    matplotlib
     networkx
     numpy
-    pyemd
     pyphen
     requests
     scikit-learn
@@ -48,6 +52,10 @@ buildPythonPackage rec {
     tqdm
   ];
 
+  optional-dependencies = {
+    vis = [ matplotlib ];
+  };
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   enabledTestPaths = [
@@ -64,6 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "Higher-level text processing, built on spaCy";
     homepage = "https://textacy.readthedocs.io/";
+    changelog = "https://github.com/chartbeat-labs/textacy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
   };
-}
+})
