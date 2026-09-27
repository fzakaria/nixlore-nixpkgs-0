From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-repair: 0.55.2 -> 0.63.5
Date: Sun, 27 Sep 2026 22:39:31 +0000
Message-ID: <567678.patch.a607200fc1b4@nixpkgs.nixlore.dev>
In-Reply-To: <567678@nixpkgs.nixlore.dev>
References: <567678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567678/commits/a607200fc1b4f69cef69142b0fafb2a3bda8a87b
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-repair/default.nix    | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
index bc22f0b4c49e..2509b0e23f6d 100644
--- a/pkgs/development/python-modules/json-repair/default.nix
+++ b/pkgs/development/python-modules/json-repair/default.nix
@@ -2,25 +2,35 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  jsonschema,
   setuptools,
+  pydantic,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "json-repair";
-  version = "0.55.2";
+  version = "0.63.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mangiucugna";
     repo = "json_repair";
-    tag = "v${version}";
-    hash = "sha256-CzoGu6JNOaqdLZK4DyDUv+TMIA+k9AlZZy1fKnpMbkE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hqVSZoTqhMEQhymhX+prUYWOXogEJ0XPK7r5DdPwg44=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    jsonschema
+  ];
+
+  optional-dependencies.schema = [
+    jsonschema
+    pydantic
+  ];
 
   disabledTestPaths = [
     # Disable benchmark tests
@@ -32,9 +42,9 @@ buildPythonPackage rec {
   meta = {
     description = "Module to repair invalid JSON, commonly used to parse the output of LLMs";
     homepage = "https://github.com/mangiucugna/json_repair/";
-    changelog = "https://github.com/mangiucugna/json_repair/releases/tag/${src.tag}";
+    changelog = "https://github.com/mangiucugna/json_repair/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ greg ];
     mainProgram = "json_repair";
   };
-}
+})
