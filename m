From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cmd2: 3.2.1 -> 3.5.1
Date: Tue, 08 Sep 2026 23:53:08 +0000
Message-ID: <561458.patch.bc355760e9bf@nixpkgs.nixlore.dev>
In-Reply-To: <561458@nixpkgs.nixlore.dev>
References: <561458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561458/commits/bc355760e9bfec0ac87d415ed18ccb71a8628120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-cmd2/cmd2/releases/tag/3.5.1
---
 .../python-modules/cmd2/default.nix           | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 75e0eedf8dab..61013b2e698b 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   glibcLocales,
   gnureadline,
   pyperclip,
@@ -11,17 +11,18 @@
   pytestCheckHook,
   rich-argparse,
   setuptools-scm,
-  wcwidth,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cmd2";
-  version = "3.2.1";
+  version = "3.5.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-bGNyobJs0Uu2IJZTyJ1zAP58FDno3KMPW2tv/bXyFPo=";
+  src = fetchFromGitHub {
+    owner = "python-cmd2";
+    repo = "cmd2";
+    tag = finalAttrs.version;
+    hash = "sha256-dntUbxlMVlss6TN8IhEaWcANqiqWgqxT35bGY7cWjcE=";
   };
 
   build-system = [ setuptools-scm ];
@@ -29,7 +30,6 @@ buildPythonPackage rec {
   dependencies = [
     pyperclip
     rich-argparse
-    wcwidth
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin gnureadline;
 
@@ -45,9 +45,6 @@ buildPythonPackage rec {
   disabledTests = [
     # Don't require vim for tests, it causes lots of rebuilds
     "test_find_editor_not_specified"
-    "test_transcript"
-    # Removed upstream after rich 15 update
-    "test_from_ansi_wrapper"
   ];
 
   pythonImportsCheck = [ "cmd2" ];
@@ -55,8 +52,8 @@ buildPythonPackage rec {
   meta = {
     description = "Enhancements for standard library's cmd module";
     homepage = "https://github.com/python-cmd2/cmd2";
-    changelog = "https://github.com/python-cmd2/cmd2/releases/tag/${version}";
+    changelog = "https://github.com/python-cmd2/cmd2/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ teto ];
   };
-}
+})
