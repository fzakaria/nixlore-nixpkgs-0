From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.218 -> 3.1.219
Date: Wed, 02 Dec 2026 08:15:39 +0000
Message-ID: <596476.patch.4f53b669f242@nixpkgs.nixlore.dev>
In-Reply-To: <596476@nixpkgs.nixlore.dev>
References: <596476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596476/commits/4f53b669f242c7d28162c9a19601594a74201c52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.219/CHANGELOG.md
---
 .../tencentcloud-sdk-python/default.nix          | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 8a87e2da55d7..dcf7fe8e4fef 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  httpx,
+  pytest-asyncio,
   pytestCheckHook,
   requests,
   setuptools,
@@ -9,21 +11,29 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.218";
+  version = "3.1.219";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-gkqYAdROYco+K1w/FQiAb9gvH5v1N/dpaGX9BeGAa50=";
+    hash = "sha256-nq0eiQ1acv8JY1tHyHsgRxn1rgp4S1eYuvi2VNCKLw4=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    async = [ httpx ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "tencentcloud" ];
 
