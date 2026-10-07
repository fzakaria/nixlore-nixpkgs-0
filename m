From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.onvif-python: 0.4.1 -> 0.4.4
Date: Wed, 07 Oct 2026 05:48:59 +0000
Message-ID: <571189.patch.a8eb4b0037fd@nixpkgs.nixlore.dev>
In-Reply-To: <571189@nixpkgs.nixlore.dev>
References: <571189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571189/commits/a8eb4b0037fd00faae32e5e8b3ea4daf83157b50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nirsimetri/onvif-python/releases/tag/v0.4.4
---
 .../python-modules/onvif-python/default.nix       | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-python/default.nix b/pkgs/development/python-modules/onvif-python/default.nix
index 12a7d4c4b006..85a4ee054911 100644
--- a/pkgs/development/python-modules/onvif-python/default.nix
+++ b/pkgs/development/python-modules/onvif-python/default.nix
@@ -6,12 +6,13 @@
   pytestCheckHook,
   requests,
   setuptools,
+  writableTmpDirAsHomeHook,
   zeep,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-python";
-  version = "0.4.1";
+  version = "0.4.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,9 +21,14 @@ buildPythonPackage (finalAttrs: {
     owner = "nirsimetri";
     repo = "onvif-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IJWgTXNKiMrRSojThtxH0Qs3sRVCrViCXgX0nTkmySM=";
+    hash = "sha256-aIsne8iHgCCKnPnB0eBOpxddyrtD0EME6GiMREbX0Ho=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "wheel>=0.48.0,<1.0.0" "wheel"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -30,7 +36,10 @@ buildPythonPackage (finalAttrs: {
     zeep
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "onvif" ];
 
