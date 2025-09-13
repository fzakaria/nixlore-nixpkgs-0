From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pychess: 1.0.5 -> 1.0.6
Date: Sat, 13 Sep 2025 15:24:40 +0000
Message-ID: <442646.patch.a8cf32dc2292@nixpkgs.nixlore.dev>
In-Reply-To: <442646@nixpkgs.nixlore.dev>
References: <442646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442646/commits/a8cf32dc2292aa4dee8348f0cd925da2df1c719a
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bumped gtksourceview4 after update in upstream
- removed standard-telnetlib as not required by upstream anymore
---
 pkgs/by-name/py/pychess/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
index 3b7cd8afd4fd..e9a94e476ca5 100644
--- a/pkgs/by-name/py/pychess/package.nix
+++ b/pkgs/by-name/py/pychess/package.nix
@@ -7,20 +7,20 @@
   wrapGAppsHook3,
   gtk3,
   gst_all_1,
-  gtksourceview,
   writableTmpDirAsHomeHook,
+  gtksourceview4,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "pychess";
-  version = "1.0.5";
+  version = "1.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pychess";
     repo = "pychess";
-    rev = "${version}";
-    hash = "sha256-hxc+vYvCeiM0+oOu1peI9qkZg5PeIsDMCiydJQAuzOk=";
+    rev = version;
+    hash = "sha256-1FJgwdZTyyZBswXFnUowSXlEXzL86C4uK2qDdseqzLs=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +33,7 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     gtk3
     gst_all_1.gst-plugins-base
-    gtksourceview
+    gtksourceview4
   ];
 
   build-system = with python3Packages; [ setuptools ];
@@ -44,7 +44,6 @@ python3Packages.buildPythonApplication rec {
     sqlalchemy
     pexpect
     psutil
-    standard-telnetlib
     websockets
     ptyprocess
   ];
