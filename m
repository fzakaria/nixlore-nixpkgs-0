From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.holoviews: 1.22.1 -> 1.23.1
Date: Sat, 22 Aug 2026 21:01:44 +0000
Message-ID: <555507.patch.f9873e54379c@nixpkgs.nixlore.dev>
In-Reply-To: <555507@nixpkgs.nixlore.dev>
References: <555507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555507/commits/f9873e54379c2c25953c62f233ec36f3328803a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/holoviz/holoviews/compare/v1.22.1...v1.23.1

Changelog: https://github.com/holoviz/holoviews/releases/tag/v1.23.1
---
 .../python-modules/holoviews/default.nix      | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/holoviews/default.nix b/pkgs/development/python-modules/holoviews/default.nix
index 60bcfd6c4d9c..5e99d68eb4a1 100644
--- a/pkgs/development/python-modules/holoviews/default.nix
+++ b/pkgs/development/python-modules/holoviews/default.nix
@@ -17,21 +17,22 @@
   pyviz-comms,
 
   # tests
-  pytestCheckHook,
-  pytest-asyncio,
   flaky,
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "holoviews";
-  version = "1.22.1";
+  version = "1.23.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "holoviz";
     repo = "holoviews";
-    tag = "v${version}";
-    hash = "sha256-rZZQgM8gchWTsgA47BVWblzWiWMuHK2vAZD/1Z8BHAk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+s7AzER7ipiqjiZL9vmno16MmhSK8Sz9LYLQ2cxNM6Y=";
   };
 
   postPatch = ''
@@ -54,13 +55,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
     flaky
-  ];
-
-  pytestFlags = [
-    "-Wignore::FutureWarning"
+    pytest-asyncio
+    pytestCheckHook
   ];
 
   disabledTests = [
@@ -87,10 +84,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python data analysis and visualization seamless and simple";
-    changelog = "https://github.com/holoviz/holoviews/releases/tag/${src.tag}";
+    changelog = "https://github.com/holoviz/holoviews/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "holoviews";
     homepage = "https://www.holoviews.org/";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
