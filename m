From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammu: 1.42.0 -> 1.43.2
Date: Sat, 02 May 2026 13:42:08 +0000
Message-ID: <515870.patch.cc81216caffd@nixpkgs.nixlore.dev>
In-Reply-To: <515870@nixpkgs.nixlore.dev>
References: <515870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515870/commits/cc81216caffd156ec44ac4bb5f38637d73bfe918
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gammu/gammu/compare/1.42.0...1.43.2
Changelogs:
> https://github.com/gammu/gammu/releases/tag/1.43.2
> https://github.com/gammu/gammu/releases/tag/1.43.1
> https://github.com/gammu/gammu/releases/tag/1.43.0
---
 pkgs/by-name/ga/gammu/bashcomp-dir.patch        |  4 +++-
 pkgs/by-name/ga/gammu/gammu-config-dialog.patch | 10 ++++++----
 pkgs/by-name/ga/gammu/package.nix               |  6 ++++--
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ga/gammu/bashcomp-dir.patch b/pkgs/by-name/ga/gammu/bashcomp-dir.patch
index de402595cd38..3e4788040f87 100644
--- a/pkgs/by-name/ga/gammu/bashcomp-dir.patch
+++ b/pkgs/by-name/ga/gammu/bashcomp-dir.patch
@@ -1,6 +1,8 @@
+diff --git a/contrib/CMakeLists.txt b/contrib/CMakeLists.txt
+index 1120c0309..62e6177ab 100644
 --- a/contrib/CMakeLists.txt
 +++ b/contrib/CMakeLists.txt
-@@ -85,7 +85,7 @@ endif (INSTALL_PHP_EXAMPLES)
+@@ -87,7 +87,7 @@ endif (INSTALL_PHP_EXAMPLES)
  if (INSTALL_BASH_COMPLETION)
      macro_optional_find_package (BashCompletion)
      if (NOT BASH_COMPLETION_FOUND)
diff --git a/pkgs/by-name/ga/gammu/gammu-config-dialog.patch b/pkgs/by-name/ga/gammu/gammu-config-dialog.patch
index f9f76bfec00b..bfa45dc674b3 100644
--- a/pkgs/by-name/ga/gammu/gammu-config-dialog.patch
+++ b/pkgs/by-name/ga/gammu/gammu-config-dialog.patch
@@ -1,14 +1,16 @@
+diff --git a/utils/gammu-config b/utils/gammu-config
+index abf278ada..fc12493cd 100755
 --- a/utils/gammu-config
 +++ b/utils/gammu-config
-@@ -59,16 +59,7 @@
+@@ -59,16 +59,7 @@ while [ "$#" -ge 1 ] ; do
      shift
  done
  
--if type dialog > /dev/null 2>&1 ; then
+-if command -v dialog > /dev/null 2>&1 ; then
 -    DIALOG=dialog
--elif type cdialog > /dev/null 2>&1 ; then
+-elif command -v cdialog > /dev/null 2>&1 ; then
 -    DIALOG=cdialog
--elif type whiptail > /dev/null 2>&1 ; then
+-elif command -v whiptail > /dev/null 2>&1 ; then
 -    DIALOG=whiptail
 -else
 -    echo "You need dialog, cdialog or whiptail installed to make this work"
diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index cbfa4693de95..474a1fc56992 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -22,13 +22,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gammu";
-  version = "1.42.0";
+  version = "1.43.2";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gammu";
     repo = "gammu";
     rev = finalAttrs.version;
-    sha256 = "sha256-aeaGHVxOMiXRU6RHws+oAnzdO9RY1jw/X/xuGfSt76I=";
+    sha256 = "sha256-+mZBELwFUEL4S3IUIIa83TaNIYQxjQE1TvWhXTcIfYc=";
   };
 
   patches = [
