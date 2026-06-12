From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.token-bucket: 0.3.0 -> 0.4.0
Date: Fri, 12 Jun 2026 23:57:38 +0000
Message-ID: <531191.patch.d3cf8e3f33f3@nixpkgs.nixlore.dev>
In-Reply-To: <531191@nixpkgs.nixlore.dev>
References: <531191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531191/commits/d3cf8e3f33f37a47eb6bc075e9ffd22367ac8436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/falconry/token-bucket/releases/tag/0.4.0
---
 .../python-modules/token-bucket/default.nix   | 29 +++++--------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/token-bucket/default.nix b/pkgs/development/python-modules/token-bucket/default.nix
index 2be53be08b13..c4e8e9aeace9 100644
--- a/pkgs/development/python-modules/token-bucket/default.nix
+++ b/pkgs/development/python-modules/token-bucket/default.nix
@@ -3,38 +3,23 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "token-bucket";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "falconry";
     repo = "token-bucket";
-    tag = version;
-    hash = "sha256-dazqJRpC8FUHOhgKFzDnIl5CT2L74J2o2Hsm0IQf4Cg=";
+    tag = finalAttrs.version;
+    hash = "sha256-ZWmrLZ3CsotGAoVdbVTz7YNrBHfCKR5t94wrdVMM3P4=";
   };
 
-  patches = [
-    # Replace imp with importlib, https://github.com/falconry/token-bucket/pull/24
-    (fetchpatch {
-      name = "remove-imp.patch";
-      url = "https://github.com/falconry/token-bucket/commit/10a3c9f4de00f4933349f66b4c72b6c96db6e766.patch";
-      hash = "sha256-Hk5+i3xzeA3F1kXRaRarWT9mff2lT2WNmTfTZvYzGYI=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "'pytest-runner'" ""
-  '';
-
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -43,8 +28,8 @@ buildPythonPackage rec {
   meta = {
     description = "Token Bucket Implementation for Python Web Apps";
     homepage = "https://github.com/falconry/token-bucket";
-    changelog = "https://github.com/falconry/token-bucket/releases/tag/${version}";
+    changelog = "https://github.com/falconry/token-bucket/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
