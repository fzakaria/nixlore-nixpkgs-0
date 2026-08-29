From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] iotas: modernize, migrate to python3Packages
Date: Sat, 29 Aug 2026 16:22:12 +0000
Message-ID: <557740.patch.529968031941@nixpkgs.nixlore.dev>
In-Reply-To: <557740@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740/commits/529968031941f11b046f9be578aa71a160619b2d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/211340 for more details.
---
 pkgs/by-name/io/iotas/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
index 467b7b3ceb25..396abecc378d 100644
--- a/pkgs/by-name/io/iotas/package.nix
+++ b/pkgs/by-name/io/iotas/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitLab,
   blueprint-compiler,
   meson,
@@ -19,7 +19,7 @@
   webkitgtk_6_0,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "iotas";
   version = "2026.7";
   pyproject = false;
@@ -53,7 +53,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     webkitgtk_6_0
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     pygobject3
     pygtkspellcheck
     requests
@@ -71,6 +71,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://gitlab.gnome.org/World/iotas/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Simple note taking with mobile-first design and Nextcloud sync";
     homepage = "https://gitlab.gnome.org/World/iotas";
     license = lib.licenses.gpl3Plus;
