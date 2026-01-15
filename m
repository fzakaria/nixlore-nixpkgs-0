From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pydicom: use finalAttrs pattern
Date: Thu, 15 Jan 2026 08:37:49 +0000
Message-ID: <480291.patch.369c2bd49220@nixpkgs.nixlore.dev>
In-Reply-To: <480291@nixpkgs.nixlore.dev>
References: <480291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480291/commits/369c2bd492209bb8cbb28cdf4504fefb4b1cc53f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydicom/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 0a8ca2dcf87c..0d8e5cd4fae0 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -26,7 +26,7 @@ let
     hash = "sha256-ji7SppKdiszaXs8yCSIPkJj4Ld++XWNw9FuxLoFLfFo=";
   };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydicom";
   version = "3.0.1";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pydicom";
     repo = "pydicom";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SvRevQehRaSp+vCtJRQVEJiC5noIJS+bGG1/q4p7/XU=";
   };
 
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     pytestCheckHook
     writableTmpDirAsHomeHook
   ]
-  ++ optional-dependencies.pixeldata;
+  ++ finalAttrs.passthru.optional-dependencies.pixeldata;
 
   passthru.pydicom-data = test_data;
 
@@ -105,7 +105,7 @@ buildPythonPackage rec {
     description = "Python package for working with DICOM files";
     mainProgram = "pydicom";
     homepage = "https://pydicom.github.io";
-    changelog = "https://github.com/pydicom/pydicom/releases/tag/v${version}";
+    changelog = "https://github.com/pydicom/pydicom/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
     badPlatforms = [
@@ -117,4 +117,4 @@ buildPythonPackage rec {
       lib.systems.inspect.patterns.isDarwin
     ];
   };
-}
+})
