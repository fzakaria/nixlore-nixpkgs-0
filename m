From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] curtail: modernize, migrate to python3Packages
Date: Sat, 29 Aug 2026 16:22:07 +0000
Message-ID: <557740.patch.101c6eb5a6d4@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/101c6eb5a6d4b607d85afe4fb9d85877acdbadce
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/211340 for more details.
---
 pkgs/by-name/cu/curtail/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index 3e3afd763167..d7b430f736d7 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   wrapGAppsHook4,
   appstream-glib,
@@ -21,7 +21,7 @@
   nix-update-script,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "curtail";
   version = "1.16.2";
   pyproject = false;
@@ -54,8 +54,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     libadwaita
   ];
 
-  propagatedBuildInputs = [
-    python3.pkgs.pygobject3
+  dependencies = [
+    python3Packages.pygobject3
   ];
 
   preInstall = ''
@@ -84,6 +84,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/Huluti/Curtail/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Simple & useful image compressor";
     mainProgram = "curtail";
     homepage = "https://github.com/Huluti/Curtail";
