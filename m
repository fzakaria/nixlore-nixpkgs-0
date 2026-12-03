From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.hass-nabucasa: 2.8.1 -> 2.9.1
Date: Thu, 03 Dec 2026 01:25:00 +0000
Message-ID: <596878.patch.561c508b5279@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/561c508b5279521e1db07a3db67728e4955684a3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/2.8.1...2.9.1

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.9.1
---
 .../python-modules/hass-nabucasa/default.nix          | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 1a0a4862ede4..20ea09c717be 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -19,6 +19,7 @@
   pytest-timeout,
   pytestCheckHook,
   pythonOlder,
+  requests,
   sentence-stream,
   setuptools,
   snitun,
@@ -31,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hass-nabucasa";
-  version = "2.8.1";
+  version = "2.9.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -40,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = finalAttrs.version;
-    hash = "sha256-awOFbUu2Rh/Fy6BPvUGAt2/+7UodPp0mPwNozWjw9cA=";
+    hash = "sha256-r6p63Mvv5GQHHIFcJA6V5QlqNKnbaHZUT/yNh9fu7d4=";
   };
 
   postPatch = ''
@@ -67,6 +68,7 @@ buildPythonPackage (finalAttrs: {
     josepy
     pycognito
     pyjwt
+    requests
     sentence-stream
     snitun
     voluptuous
@@ -84,6 +86,11 @@ buildPythonPackage (finalAttrs: {
     xmltodict
   ];
 
+  disabledTests = [
+    # missing snapshot
+    "test_upload_exceptions_while_uploading"
+  ];
+
   pythonImportsCheck = [ "hass_nabucasa" ];
 
   meta = {
