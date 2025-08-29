From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] saldo: 0.6.0 -> 0.8.0
Date: Fri, 29 Aug 2025 23:00:36 +0000
Message-ID: <438417.patch.66c187580393@nixpkgs.nixlore.dev>
In-Reply-To: <438417@nixpkgs.nixlore.dev>
References: <438417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438417/commits/66c187580393c803979548ee328b5e9a24974044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/tabos/saldo/-/compare/0.6.0...0.8.0
---
 pkgs/by-name/sa/saldo/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/saldo/package.nix b/pkgs/by-name/sa/saldo/package.nix
index 77db57392ac5..07c54fc3a85e 100644
--- a/pkgs/by-name/sa/saldo/package.nix
+++ b/pkgs/by-name/sa/saldo/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   python3,
   appstream-glib,
+  blueprint-compiler,
   desktop-file-utils,
   glib,
   libxml2,
@@ -14,18 +15,19 @@
   libadwaita,
   librsvg,
   gtk4,
+  gitUpdater,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "saldo";
-  version = "0.6.0";
+  version = "0.8.0";
   pyproject = false;
 
   src = fetchFromGitLab {
     owner = "tabos";
     repo = "saldo";
     tag = version;
-    hash = "sha256-x/um40sRD58d5LuuJlyietCV1Rw4H5VSO0I3ZwD5kO8=";
+    hash = "sha256-L4xx9tYDiAoykoiqvXhkbnayYQyTVl1qgi3LBNDoWjg=";
   };
 
   postPatch = ''
@@ -34,6 +36,7 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [
     appstream-glib # for appstream-util
+    blueprint-compiler
     desktop-file-utils # for desktop-file-validate
     glib # for glib-compile-resources
     libxml2 # for xmllint
@@ -59,11 +62,13 @@ python3.pkgs.buildPythonApplication rec {
     schwifty
   ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "Banking application for small screens";
     homepage = "https://www.tabos.org/projects/saldo/";
     license = licenses.gpl3Plus;
-    mainProgram = "org.tabos.banking";
+    mainProgram = "org.tabos.saldo";
     maintainers = with maintainers; [ dotlambda ];
   };
 }
