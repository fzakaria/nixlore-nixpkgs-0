From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.gradio-client: 2.0.1 -> 2.2.0
Date: Mon, 23 Feb 2026 23:29:40 +0000
Message-ID: <493480.patch.a9b9af1579fc@nixpkgs.nixlore.dev>
In-Reply-To: <493480@nixpkgs.nixlore.dev>
References: <493480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493480/commits/a9b9af1579fc6750496b2766ddb600824b45e2b4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/gradio-app/gradio/compare/7a8894d7249ee20c2f7a896237e290e99661fd43...8b03393a51e1e03fb04cb0a41b9a5dc3266a58aa
---
 .../python-modules/gradio/client.nix          | 34 +++++++------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 7c218fabfdae..d15947dc3e66 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -30,9 +30,9 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gradio-client";
-  version = "2.0.1";
+  version = "2.2.0";
   pyproject = true;
 
   # no tests on pypi
@@ -40,32 +40,25 @@ buildPythonPackage rec {
     owner = "gradio-app";
     repo = "gradio";
     # not to be confused with @gradio/client@${version}
-    # tag = "gradio_client@${version}";
+    # tag = "gradio_client@${finalAttrs.version}";
     # TODO: switch back to a tag next release, if they tag it.
-    rev = "7a8894d7249ee20c2f7a896237e290e99661fd43"; # 2.0.1
+    rev = "8b03393a51e1e03fb04cb0a41b9a5dc3266a58aa"; # 2.2.0
     sparseCheckout = [
       "client/python"
       "gradio/media_assets"
     ];
-    hash = "sha256-p3okK48DJjjyvUzedNR60r5P8aKUxjE+ocb3EplZ6Uk=";
+    hash = "sha256-LkTZwPyHe1w8D5unEMW7dBGKNHxM7gWJ7I+4HwiexKk=";
   };
 
-  sourceRoot = "${src.name}/client/python";
+  sourceRoot = "${finalAttrs.src.name}/client/python";
 
+  # Because we set sourceRoot above, the folders "client/python"
+  # don't exist, as far as this is concerned.
   postPatch = ''
-    # Because we set sourceRoot above, the folders "client/python"
-    # don't exist, as far as this is concerned.
     substituteInPlace test/conftest.py \
       --replace-fail 'from client.python.test import media_data' 'import media_data'
   '';
 
-  # upstream adds upper constraints because they can, not because the need to
-  # https://github.com/gradio-app/gradio/pull/4885
-  pythonRelaxDeps = [
-    # only backward incompat is dropping py3.7 support
-    "websockets"
-  ];
-
   build-system = [
     hatchling
     hatch-requirements-txt
@@ -105,10 +98,6 @@ buildPythonPackage rec {
     cat ${./conftest-skip-network-errors.py} >> test/conftest.py
   '';
 
-  pytestFlags = [
-    #"-x" "-Wignore" # uncomment for debugging help
-  ];
-
   enabledTestPaths = [
     "test/"
   ];
@@ -135,10 +124,11 @@ buildPythonPackage rec {
   };
 
   meta = {
-    homepage = "https://www.gradio.app/";
-    changelog = "https://github.com/gradio-app/gradio/releases/tag/gradio_client@${version}";
     description = "Lightweight library to use any Gradio app as an API";
+    homepage = "https://www.gradio.app/";
+    downloadPage = "https://github.com/gradio-app/gradio/tree/main/client/python";
+    # changelog = "https://github.com/gradio-app/gradio/releases/tag/${finalAttrs.src.tag}"; TODO: uncomment if the tag exists
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pbsds ];
   };
-}
+})
