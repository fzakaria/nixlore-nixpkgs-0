From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] lxterminal: small cleanup
Date: Sat, 23 Aug 2025 07:38:25 +0000
Message-ID: <436105.patch.2cddeeb21195@nixpkgs.nixlore.dev>
In-Reply-To: <436105@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105/commits/2cddeeb21195301e2d8c36a4b3dcbb2d1c5e60c7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxterminal/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/lx/lxterminal/package.nix b/pkgs/by-name/lx/lxterminal/package.nix
index 9fb97945ae4e..e698ad2c501a 100644
--- a/pkgs/by-name/lx/lxterminal/package.nix
+++ b/pkgs/by-name/lx/lxterminal/package.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  automake,
-  autoconf,
+  autoreconfHook,
   intltool,
   pkg-config,
   gtk3,
@@ -26,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lxde";
     repo = "lxterminal";
     tag = finalAttrs.version;
-    sha256 = "sha256-oDWh0U4QWJ84hTfq1oaAmDJM+IY0eJqOUey0qBgZN5U=";
+    hash = "sha256-oDWh0U4QWJ84hTfq1oaAmDJM+IY0eJqOUey0qBgZN5U=";
   };
 
   configureFlags = [
@@ -35,8 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    automake
-    autoconf
+    autoreconfHook
     intltool
     pkg-config
     wrapGAppsHook3
@@ -57,10 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./respect-xml-catalog-files-var.patch
   ];
 
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
   doCheck = true;
 
   passthru.tests.test = nixosTests.terminal-emulators.lxterminal;
