From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] keymap-drawer: use `finalAttrs`
Date: Wed, 22 Oct 2025 02:49:07 +0000
Message-ID: <454428.patch.65bbbee21d58@nixpkgs.nixlore.dev>
In-Reply-To: <454428@nixpkgs.nixlore.dev>
References: <454428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454428/commits/65bbbee21d586a7280f69529fa10ea7bfa6ab2fa
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keymap-drawer/default.nix          | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
index fffc10aa8252..fbaac5b8a02d 100644
--- a/pkgs/development/python-modules/keymap-drawer/default.nix
+++ b/pkgs/development/python-modules/keymap-drawer/default.nix
@@ -19,11 +19,8 @@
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
@@ -31,7 +28,7 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "caksoylar";
     repo = "keymap-drawer";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-X3O5yspEdey03YQ6JsYN/DE9NUiq148u1W6LQpUQ3ns=";
   };
 
@@ -72,7 +69,7 @@ buildPythonPackage {
   meta = {
     description = "Module and CLI tool to help parse and draw keyboard layouts";
     homepage = "https://github.com/caksoylar/keymap-drawer";
-    changelog = "https://github.com/caksoylar/keymap-drawer/releases/tag/v${version}";
+    changelog = "https://github.com/caksoylar/keymap-drawer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       MattSturgeon
@@ -84,4 +81,4 @@ buildPythonPackage {
     # incompatibility, thanks to a Python override
     broken = lib.versionAtLeast tree-sitter.version "0.25.0";
   };
-}
+})
