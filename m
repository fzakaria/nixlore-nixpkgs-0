From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] napari: 0.6.4 -> 0.6.6
Date: Wed, 21 Jan 2026 23:24:08 +0000
Message-ID: <482472.patch.1226b3779dc8@nixpkgs.nixlore.dev>
In-Reply-To: <482472@nixpkgs.nixlore.dev>
References: <482472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482472/commits/1226b3779dc845e25f7d6c9d2da5c40ae2d9b276
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/napari/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index 05867d8c3b7f..a168d3ddab46 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -45,21 +45,16 @@
 
 mkDerivationWith buildPythonPackage rec {
   pname = "napari";
-  version = "0.6.4";
+  version = "0.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari";
     tag = "v${version}";
-    hash = "sha256-SmFDIj170CWRuQ/rQX+Nc3cME4GCItNGkxIPPWIn7AA=";
+    hash = "sha256-F0l6GWyZ6n4HNZW7XyUk4ZBPQfrAW4DWixCaRHViDPI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "scikit-image[data]>=0.19.1" "scikit-image"
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
@@ -100,6 +95,12 @@ mkDerivationWith buildPythonPackage rec {
   ]
   ++ dask.optional-dependencies.array;
 
+  pythonRelaxDeps = [
+    "app-model"
+    "psygnal"
+    "vispy"
+  ];
+
   postFixup = ''
     wrapQtApp $out/bin/napari
   '';
