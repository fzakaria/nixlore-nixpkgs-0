From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.unidic: modernize and migrate to pyproject
Date: Fri, 22 May 2026 00:55:15 +0000
Message-ID: <522861.patch.66436fe221aa@nixpkgs.nixlore.dev>
In-Reply-To: <522861@nixpkgs.nixlore.dev>
References: <522861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522861/commits/66436fe221aadd0c7aeab207c9cd5c0f6627bc27
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unidic/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
index 56c570af47e7..415469fdea7c 100644
--- a/pkgs/development/python-modules/unidic/default.nix
+++ b/pkgs/development/python-modules/unidic/default.nix
@@ -10,17 +10,18 @@
   plac,
   cython,
   platformdirs,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "unidic";
   version = "1.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "polm";
     repo = "unidic-py";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-srhQDXGgoIMhYuCbyQB3kF4LrODnoOqLbjBQMvhPieY=";
   };
 
@@ -31,10 +32,9 @@ buildPythonPackage rec {
       --replace "wasabi>=0.6.0,<1.0.0" "wasabi"
   '';
 
-  # no tests
-  doCheck = false;
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     tqdm
     wasabi
@@ -56,4 +56,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
