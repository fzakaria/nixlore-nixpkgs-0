From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _7kaa: 2.15.6 -> 2.15.7
Date: Wed, 04 Nov 2026 03:44:37 +0000
Message-ID: <582977.patch.e545f759bab9@nixpkgs.nixlore.dev>
In-Reply-To: <582977@nixpkgs.nixlore.dev>
References: <582977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582977/commits/e545f759bab94389055d2d040f34dd438e0e3b4f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [original upstream repository](https://github.com/the3dfxdude/7kaa)
was archived on 28 September 2023. The new
[source](https://sourceforge.net/projects/skfans/) is at Source Forge.

[Changelog](https://sourceforge.net/p/skfans/7kaa/ci/v2.15.7/tree/README)
---
 pkgs/by-name/_7/_7kaa/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/_7/_7kaa/package.nix b/pkgs/by-name/_7/_7kaa/package.nix
index cad0e77f4535..7f54855fbe31 100644
--- a/pkgs/by-name/_7/_7kaa/package.nix
+++ b/pkgs/by-name/_7/_7kaa/package.nix
@@ -6,17 +6,17 @@
   autoconf-archive,
   pkg-config,
   fetchurl,
-  fetchFromGitHub,
+  fetchgit,
   openal,
   enet,
   SDL2,
   curl,
   gettext,
   libiconv,
+  makeWrapper,
 }:
-
 let
-  version = "2.15.6";
+  version = "2.15.7";
 
   musicVersion = lib.versions.majorMinor version;
   music = stdenv.mkDerivation {
@@ -40,16 +40,16 @@ gccStdenv.mkDerivation (finalAttrs: {
   pname = "7kaa";
   inherit version;
 
-  src = fetchFromGitHub {
-    owner = "the3dfxdude";
-    repo = "7kaa";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/skfans/7kaa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kkM+kFQ+tGHS5NrVPeDMRWFQb7waESt8xOLfFGaGdgo=";
+    hash = "sha256-XnRBZjdioZIBbmhh/IK2NpqhB/yno08hkV05XBt+1b0=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     autoconf-archive
+    makeWrapper
     pkg-config
   ];
 
@@ -66,6 +66,8 @@ gccStdenv.mkDerivation (finalAttrs: {
     autoupdate
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
+
   hardeningDisable = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
     "stackprotector"
   ];
@@ -75,13 +77,18 @@ gccStdenv.mkDerivation (finalAttrs: {
     cp -R ${music}/MUSIC $out/share/7kaa/
     cp ${music}/COPYING-Music.txt $out/share/7kaa/MUSIC
     cp ${music}/COPYING-Music.txt $out/share/doc/7kaa
+
+    wrapProgram $out/bin/7kaa \
+      --set SKDATA $out/share/7kaa/
   '';
 
   # Multiplayer is auto-disabled for non-x86 system
 
   meta = {
+    changelog = "https://sourceforge.net/p/skfans/7kaa/ci/v${finalAttrs.version}/tree/README";
     homepage = "https://www.7kfans.com";
     description = "GPL release of the Seven Kingdoms with multiplayer (available only on x86 platforms)";
+    mainProgram = "7kaa";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.x86_64 ++ lib.platforms.aarch64;
     maintainers = with lib.maintainers; [ _1000101 ];
