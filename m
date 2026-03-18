From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] keymap-drawer: switch to fixpoint-args
Date: Wed, 18 Mar 2026 18:05:34 +0000
Message-ID: <501083.patch.39fa58b4b864@nixpkgs.nixlore.dev>
In-Reply-To: <501083@nixpkgs.nixlore.dev>
References: <501083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501083/commits/39fa58b4b86434e96204f03bf699325f69b01202
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage recently added fixpoint-args support (finalAttrs).
---
 .../python-modules/keymap-drawer/default.nix  | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index bece9396dd9f..b2deb98d9944 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   pythonOlder,
 
-  keymap-drawer,
   nix-update-script,
   pcpp,
   platformdirs,
@@ -19,11 +18,8 @@
   tree-sitter-grammars,
   versionCheckHook,
 }:
-let
+buildPythonPackage (finalAttrs: {
   version = "0.22.1";
-in
-buildPythonPackage {
-  inherit version;
   pname = "keymap-drawer";
   pyproject = true;
   disabled = pythonOlder "3.12";
@@ -31,7 +27,7 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "caksoylar";
     repo = "keymap-drawer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-X3O5yspEdey03YQ6JsYN/DE9NUiq148u1W6LQpUQ3ns=";
   };
 
@@ -58,20 +54,15 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "keymap_drawer" ];
 
-  versionCheckProgram = "${placeholder "out"}/bin/keymap";
-
   passthru.tests = callPackages ./tests {
-    # Explicitly pass the correctly scoped package.
-    # The top-level package will still resolve to itself, because the way
-    # `toPythonApplication` interacts with scopes is weird.
-    inherit keymap-drawer;
+    keymap-drawer = finalAttrs.finalPackage;
   };
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Module and CLI tool to help parse and draw keyboard layouts";
     homepage = "https://github.com/caksoylar/keymap-drawer";
-    changelog = "https://github.com/caksoylar/keymap-drawer/releases/tag/v${version}";
+    changelog = "https://github.com/caksoylar/keymap-drawer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       MattSturgeon
@@ -83,4 +74,4 @@ buildPythonPackage {
     # incompatibility, thanks to a Python override
     broken = lib.versionAtLeast tree-sitter.version "0.25.0";
   };
-}
+})
