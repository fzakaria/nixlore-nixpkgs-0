From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dummy: cleanup
Date: Sat, 21 Feb 2026 20:29:34 +0000
Message-ID: <492860.patch.f83b0ae33849@nixpkgs.nixlore.dev>
In-Reply-To: <492860@nixpkgs.nixlore.dev>
References: <492860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492860/commits/f83b0ae33849e03236c124ea7a3b3162027229db
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/git-dummy/default.nix      | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/git-dummy/default.nix b/pkgs/development/python-modules/git-dummy/default.nix
index 2fffa2d6e06c..156ab57fe99b 100644
--- a/pkgs/development/python-modules/git-dummy/default.nix
+++ b/pkgs/development/python-modules/git-dummy/default.nix
@@ -3,14 +3,20 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  installShellFiles,
+
+  # build-system
   setuptools,
+
+  # dependencies
   gitpython,
-  typer,
   pydantic-settings,
+  typer,
+
+  # nativeBuildInputs
+  installShellFiles,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "git-dummy";
   version = "0.1.2";
   pyproject = true;
@@ -18,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "initialcommit-com";
     repo = "git-dummy";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-viybxn2J7SO7NgSvjwlP+tgtm+H6QrACafIy82d9XEk=";
   };
 
@@ -26,8 +32,8 @@ buildPythonPackage rec {
 
   dependencies = [
     gitpython
-    typer
     pydantic-settings
+    typer
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -42,9 +48,11 @@ buildPythonPackage rec {
     '';
 
   meta = {
-    homepage = "https://github.com/initialcommit-com/git-dummy";
     description = "Generate dummy Git repositories populated with the desired number of commits, branches, and structure";
+    homepage = "https://github.com/initialcommit-com/git-dummy";
+    changelog = "https://github.com/initialcommit-com/git-dummy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ mathiassven ];
+    mainProgram = "git-dummy";
   };
-}
+})
