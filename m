From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytoolconfig: modernize
Date: Tue, 01 Dec 2026 07:59:40 +0000
Message-ID: <596001.patch.e73fa499d03c@nixpkgs.nixlore.dev>
In-Reply-To: <596001@nixpkgs.nixlore.dev>
References: <596001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596001/commits/e73fa499d03c2446e721c65a681e4f16e2409500
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytoolconfig/default.nix    | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pytoolconfig/default.nix b/pkgs/development/python-modules/pytoolconfig/default.nix
index 3830d4f848ea..521a030d5805 100644
--- a/pkgs/development/python-modules/pytoolconfig/default.nix
+++ b/pkgs/development/python-modules/pytoolconfig/default.nix
@@ -15,7 +15,7 @@
   tabulate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytoolconfig";
   version = "1.4.0";
   pyproject = true;
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bagel897";
     repo = "pytoolconfig";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-n1eajQQNCAQ8BJuDw4TzSGNjgT3YVTVw5HkyZsB0GlU=";
   };
 
@@ -32,9 +32,7 @@ buildPythonPackage rec {
     "doc"
   ];
 
-  env.PDM_PEP517_SCM_VERSION = version;
-
-  nativeBuildInputs = [
+  build-system = [
     pdm-backend
 
     # docs
@@ -43,9 +41,9 @@ buildPythonPackage rec {
     sphinx-rtd-theme
     sphinxHook
   ]
-  ++ optional-dependencies.doc;
+  ++ finalAttrs.passthru.optional-dependencies.doc;
 
-  propagatedBuildInputs = [ packaging ];
+  dependencies = [ packaging ];
 
   optional-dependencies = {
     validation = [ pydantic ];
@@ -61,16 +59,16 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   meta = {
     description = "Python tool configuration";
     homepage = "https://github.com/bagel897/pytoolconfig";
-    changelog = "https://github.com/bagel897/pytoolconfig/releases/tag/v${version}";
+    changelog = "https://github.com/bagel897/pytoolconfig/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
       fab
       hexa
     ];
   };
-}
+})
