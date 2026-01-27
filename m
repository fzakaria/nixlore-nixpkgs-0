From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saldo: 0.8.3 -> 0.8.4
Date: Tue, 27 Jan 2026 22:07:42 +0000
Message-ID: <484535.patch.d7f57d22b42f@nixpkgs.nixlore.dev>
In-Reply-To: <484535@nixpkgs.nixlore.dev>
References: <484535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484535/commits/d7f57d22b42f8d9b623e6d7597c51db7b49486ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/tabos/saldo/-/compare/0.8.3...0.8.4

Changelog: https://gitlab.com/tabos/saldo/-/blob/0.8.4/NEWS
---
 pkgs/by-name/sa/saldo/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/saldo/package.nix b/pkgs/by-name/sa/saldo/package.nix
index d745890b300b..7a862b8c8725 100644
--- a/pkgs/by-name/sa/saldo/package.nix
+++ b/pkgs/by-name/sa/saldo/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitLab,
   python3,
-  appstream-glib,
+  appstream,
   blueprint-compiler,
   desktop-file-utils,
   glib,
@@ -20,14 +20,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "saldo";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "tabos";
     repo = "saldo";
     tag = version;
-    hash = "sha256-ItdEse9ab5spvxcWn1FTAl7ppfjohRr0CXI4ImiSe+g=";
+    hash = "sha256-QOhHDbXq+QHq6XV/ejt5+Si1bXRZZxLjsRlWVw7Zsuk=";
   };
 
   postPatch = ''
@@ -35,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   nativeBuildInputs = [
-    appstream-glib # for appstream-util
+    appstream # for appstreamcli
     blueprint-compiler
     desktop-file-utils # for desktop-file-validate
     glib # for glib-compile-resources
@@ -65,6 +65,7 @@ python3.pkgs.buildPythonApplication rec {
   passthru.updateScript = gitUpdater { };
 
   meta = {
+    changelog = "https://gitlab.com/tabos/saldo/-/blob/${src.tag}/NEWS";
     description = "Banking application for small screens";
     homepage = "https://www.tabos.org/projects/saldo/";
     license = lib.licenses.gpl3Plus;
