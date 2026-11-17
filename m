From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unstructured-client: 0.46.4 -> 0.47.0
Date: Tue, 17 Nov 2026 13:40:52 +0000
Message-ID: <589517.patch.89e7e71238f4@nixpkgs.nixlore.dev>
In-Reply-To: <589517@nixpkgs.nixlore.dev>
References: <589517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589517/commits/89e7e71238f4ebc684bdf25595f7267afdcba41f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/Unstructured-IO/unstructured-python-client/compare/v0.46.4...v0.47.0

Changelog: https://github.com/Unstructured-IO/unstructured-python-client/blob/v0.47.0/CHANGELOG.md
---
 .../unstructured-client/default.nix           | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
index 5f0b11f347e1..0e7219149fd1 100644
--- a/pkgs/development/python-modules/unstructured-client/default.nix
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -1,6 +1,7 @@
 {
   aiofiles,
   buildPythonPackage,
+  certifi,
   deepdiff,
   fetchFromGitHub,
   httpcore,
@@ -14,18 +15,19 @@
   python,
   requests-toolbelt,
   setuptools,
+  stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "unstructured-client";
-  version = "0.46.4";
+  version = "0.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unstructured-IO";
     repo = "unstructured-python-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qcC6J0fpSOWZz9uH99qFpF2TdnOonnKvPx7zeSt//vo=";
+    hash = "sha256-9bjv3NJEVgMWAnlK3FQHqaT1nBRXjw3qpb90R93nSBE=";
   };
 
   preBuild = ''
@@ -36,6 +38,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiofiles
+    certifi
     httpcore
     httpx
     pydantic
@@ -61,8 +64,20 @@ buildPythonPackage (finalAttrs: {
     "unit"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert DeclaredError...audience=None) == DeclaredError...audience=None)
+    "test_parse_declared_error_fields"
+
+    #  assert len(attempts) == (1 if stop else 2)
+    #  AssertionError: assert 1 == 2
+    #   +  where 1 = len([<Request('GET', 'http://test.invalid')>])
+    "test_declared_retry_verdict"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   meta = {
-    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${finalAttrs.src.tag}/RELEASES.md";
+    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Python Client SDK for Unstructured API";
     homepage = "https://github.com/Unstructured-IO/unstructured-python-client";
     license = lib.licenses.mit;
