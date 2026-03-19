From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ogre-next: add pkgConfigModules and pkg-config test
Date: Thu, 19 Mar 2026 02:43:50 +0000
Message-ID: <501202.patch.da048a16af65@nixpkgs.nixlore.dev>
In-Reply-To: <501202@nixpkgs.nixlore.dev>
References: <501202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501202/commits/da048a16af65e02d01bf9fdc13888ca7a6d85c18
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/og/ogre-next/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
index 8e0eb1b4c5aa..4a8bf556a739 100644
--- a/pkgs/by-name/og/ogre-next/package.nix
+++ b/pkgs/by-name/og/ogre-next/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch2,
+  testers,
 
   cmake,
   ninja,
@@ -75,12 +76,23 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "OGRE_CONFIG_ENABLE_STBI" true)
   ];
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "3D Object-Oriented Graphics Rendering Engine";
     homepage = "https://www.ogre3d.org/";
     maintainers = with lib.maintainers; [
       marcin-serwin
     ];
+    pkgConfigModules = [
+      "OGRE"
+      "OGRE-Hlms"
+      "OGRE-MeshLodGenerator"
+      "OGRE-Overlay"
+    ];
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
 
