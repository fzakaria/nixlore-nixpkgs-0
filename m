From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.acquire: use finalAttrs
Date: Wed, 25 Nov 2026 14:49:02 +0000
Message-ID: <593111.patch.a5b8f9cfe4c9@nixpkgs.nixlore.dev>
In-Reply-To: <593111@nixpkgs.nixlore.dev>
References: <593111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593111/commits/a5b8f9cfe4c98077b0c77c835b8b52aa1480af30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4
---
 .../python-modules/acquire/default.nix        | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/acquire/default.nix b/pkgs/development/python-modules/acquire/default.nix
index a0d7e8ee07f7..e1e617332f23 100644
--- a/pkgs/development/python-modules/acquire/default.nix
+++ b/pkgs/development/python-modules/acquire/default.nix
@@ -14,8 +14,18 @@
   setuptools,
   setuptools-scm,
 }:
-
-buildPythonPackage rec {
+let
+  fullDeps = [
+    dissect-target
+    minio
+    pycryptodome
+    requests
+    requests-toolbelt
+    rich
+  ]
+  ++ dissect-target.optional-dependencies.full;
+in
+buildPythonPackage (finalAttrs: {
   pname = "acquire";
   version = "3.22";
   pyproject = true;
@@ -23,7 +33,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "acquire";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-CtzVHnQALqA5D0wJQ74lAw9HunVFZEkKvij6RQaQrBE=";
   };
 
@@ -39,18 +49,10 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    full = [
-      dissect-target
-      minio
-      pycryptodome
-      requests
-      requests-toolbelt
-      rich
-    ]
-    ++ dissect-target.optional-dependencies.full;
+    full = fullDeps;
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
+  nativeCheckInputs = [ pytestCheckHook ] ++ fullDeps;
 
   disabledTests = [
     "output_encrypt"
@@ -65,8 +67,8 @@ buildPythonPackage rec {
   meta = {
     description = "Tool to quickly gather forensic artifacts from disk images or a live system";
     homepage = "https://github.com/fox-it/acquire";
-    changelog = "https://github.com/fox-it/acquire/releases/tag/${src.tag}";
+    changelog = "https://github.com/fox-it/acquire/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
