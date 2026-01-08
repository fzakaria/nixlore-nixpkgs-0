From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.m2crypto: build from GitLab source
Date: Thu, 08 Jan 2026 20:27:26 +0000
Message-ID: <478186.patch.6f7f177d6fac@nixpkgs.nixlore.dev>
In-Reply-To: <478186@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186/commits/6f7f177d6fac2ccb2542041604cc9cd9678150d8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/m2crypto/default.nix       | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/m2crypto/default.nix b/pkgs/development/python-modules/m2crypto/default.nix
index a00ef09608df..ea9e7f9acd76 100644
--- a/pkgs/development/python-modules/m2crypto/default.nix
+++ b/pkgs/development/python-modules/m2crypto/default.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
-  fetchurl,
+  fetchFromGitLab,
   openssl,
   pytestCheckHook,
   setuptools,
@@ -15,9 +14,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.45.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-0PyBqIKO2/QwhDKzBAvwa7JrrZWruefUaQthGFUeduw=";
+  src = fetchFromGitLab {
+    owner = "m2crypto";
+    repo = "m2crypto";
+    tag = finalAttrs.version;
+    hash = "sha256-jg7XcYE7oTOkePDJPXyM/X+vE8F2pIvJbwrVj6KJ3eM=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +43,14 @@ buildPythonPackage (finalAttrs: {
     openssl
   ];
 
+  disabledTests = [
+    # Connection refused
+    "test_makefile_err"
+  ];
+
+  # Tests require localhost access
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "M2Crypto" ];
 
   meta = {
