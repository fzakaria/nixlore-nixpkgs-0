From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] jedit: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:50:48 +0000
Message-ID: <600716.patch.23a43c6f41fa@nixpkgs.nixlore.dev>
In-Reply-To: <600716@nixpkgs.nixlore.dev>
References: <600716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600716/commits/23a43c6f41fa510ce211bacee1596d57b74fd032
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jedit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/je/jedit/package.nix b/pkgs/by-name/je/jedit/package.nix
index 18ca338dc964..324c878b743a 100644
--- a/pkgs/by-name/je/jedit/package.nix
+++ b/pkgs/by-name/je/jedit/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchgit,
   ant,
+  bashNonInteractive,
   jdk,
   jre,
   xmlstarlet,
@@ -67,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "public class MiscUtilitiesTest" "@org.junit.Ignore public class MiscUtilitiesTest"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     ant
     jdk
@@ -74,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     stripJavaArchivesHook
   ];
 
+  # Shebang of jedit
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     runHook preBuild
     ln -s ${finalAttrs.ivyDeps}/lib ./lib
