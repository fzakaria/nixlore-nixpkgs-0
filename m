From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git: use finalAttrs pattern for version string
Date: Tue, 06 Oct 2026 08:56:00 +0000
Message-ID: <570813.patch.962bfd534939@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813/commits/962bfd5349395bf816ea55da8268cdf907a053f8
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 4c5e74905498..a07aaa8437b7 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -67,7 +67,6 @@ assert svnSupport -> perlSupport;
 assert withBreakingChanges -> rustSupport;
 
 let
-  version = "2.56.1";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [
     CGI
@@ -104,16 +103,16 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString (
       !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2
     ) "-minimal";
-  inherit version;
+  version = "2.56.1";
 
   src = fetchurl {
     url =
-      if lib.strings.hasInfix "-rc" version then
+      if lib.strings.hasInfix "-rc" finalAttrs.version then
         "https://www.kernel.org/pub/software/scm/git/testing/git-${
-          builtins.replaceStrings [ "-" ] [ "." ] version
+          builtins.replaceStrings [ "-" ] [ "." ] finalAttrs.version
         }.tar.xz"
       else
-        "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
+        "https://www.kernel.org/pub/software/scm/git/git-${finalAttrs.version}.tar.xz";
     hash = "sha256-8LC/iSZLm9LhxkA2PnUpZDmJ2nYoFgBHPFB0XNNKYH8=";
   };
 
@@ -662,7 +661,7 @@ stdenv.mkDerivation (finalAttrs: {
       git-svn-version = testers.testVersion {
         package = finalAttrs.finalPackage;
         command = "git svn --version";
-        version = "git-svn version ${version}";
+        version = "git-svn version ${finalAttrs.version}";
       };
     }
     // tests.fetchgit;
@@ -683,7 +682,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://git-scm.com/";
     description = "Distributed version control system";
     license = lib.licenses.gpl2Only;
-    changelog = "https://github.com/git/git/blob/v${version}/Documentation/RelNotes/${version}.adoc";
+    changelog = "https://github.com/git/git/blob/v${finalAttrs.version}/Documentation/RelNotes/${finalAttrs.version}.adoc";
 
     longDescription = ''
       Git, a popular distributed version control system designed to
