From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/39] autosuspend: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:08 +0000
Message-ID: <518115.patch.41c4dfc6d771@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/41c4dfc6d77178ef5dcb77b5f19e33d2ca6cb370
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autosuspend/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
index fe75c939e0d2..c7e664a61f3c 100644
--- a/pkgs/by-name/au/autosuspend/package.nix
+++ b/pkgs/by-name/au/autosuspend/package.nix
@@ -3,13 +3,13 @@
   dbus,
   fetchFromGitHub,
   nixosTests,
-  python3,
+  python3Packages,
   sphinxHook,
   withDocs ? true,
   withMan ? true,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "autosuspend";
   version = "10.1.0";
   pyproject = true;
@@ -42,11 +42,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   sphinxBuilders = lib.optionals withDocs [ "html" ] ++ lib.optionals withMan [ "man" ];
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     dbus-python
     icalendar
     jsonpath-ng
@@ -62,7 +62,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   optional-dependencies = {
-    docs = with python3.pkgs; [
+    docs = with python3Packages; [
       furo
       recommonmark
       sphinx-autodoc-typehints
@@ -71,7 +71,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ];
   };
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     dbus
     freezegun
     pytest-cov-stub
