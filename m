From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.jupyterhub: 5.4.4 -> 5.4.5
Date: Sun, 03 May 2026 18:40:03 +0000
Message-ID: <516186.patch.e51d56068267@nixpkgs.nixlore.dev>
In-Reply-To: <516186@nixpkgs.nixlore.dev>
References: <516186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516186/commits/e51d560682670eda28f1a1b72dc53ed29bfb6fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyterhub/default.nix     | 40 +++++++++----------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 6f6456e96af6..b7b9109a7278 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchNpmDeps,
@@ -44,22 +45,25 @@
   requests-mock,
   versionCheckHook,
   virtualenv,
+  # darwin-only
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyterhub";
-  version = "5.4.4";
+  version = "5.4.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jupyterhub";
     repo = "jupyterhub";
-    tag = version;
-    hash = "sha256-c7xbZvq43YT8EE3rnuJDotIsD/pEgnQvJX8U46q6yq0=";
+    tag = finalAttrs.version;
+    hash = "sha256-MdwH9IAV12GqmWc0tfCUi2NA5sT0BFlwCr20JVRzduU=";
   };
 
   npmDeps = fetchNpmDeps {
-    inherit src;
+    inherit (finalAttrs) src;
     hash = "sha256-64FRdLHBpnywpCLjsMoXmWp/tK00+QwNIR9yAoQFIbg=";
   };
 
@@ -114,22 +118,16 @@ buildPythonPackage rec {
     mock
     nbclassic
     playwright
-    # require pytest-asyncio<0.23
-    # https://github.com/jupyterhub/jupyterhub/pull/4663
-    (pytest-asyncio.overrideAttrs (
-      final: prev: {
-        version = "0.21.2";
-        src = fetchFromGitHub {
-          inherit (prev.src) owner repo;
-          tag = "v${final.version}";
-          hash = "sha256-AVVvdo/CDF9IU6l779sLc7wKz5h3kzMttdDNTPLYxtQ=";
-        };
-      }
-    ))
+    pytest-asyncio
     pytestCheckHook
     requests-mock
     versionCheckHook
     virtualenv
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 13] Permission denied:
+    # '/private/tmp/temp_user_1/Library/Jupyter/runtime/jpserver-45402-open.html'
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
@@ -165,15 +163,17 @@ buildPythonPackage rec {
     "jupyterhub/tests/test_user.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Serves multiple Jupyter notebook instances";
     homepage = "https://github.com/jupyterhub/jupyterhub";
-    changelog = "https://github.com/jupyterhub/jupyterhub/blob/${version}/docs/source/reference/changelog.md";
+    changelog = "https://github.com/jupyterhub/jupyterhub/blob/${finalAttrs.src.tag}/docs/source/reference/changelog.md";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.jupyter ];
     badPlatforms = [
       # E   OSError: dlopen(/nix/store/43zml0mlr17r5jsagxr00xxx91hz9lky-openpam-20170430/lib/libpam.so, 6): image not found
-      lib.systems.inspect.patterns.isDarwin
+      # lib.systems.inspect.patterns.isDarwin
     ];
   };
-}
+})
