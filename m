From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkclipblock: remove gtk2 support
Date: Tue, 11 Aug 2026 19:45:17 +0000
Message-ID: <551590.patch.76900bb12968@nixpkgs.nixlore.dev>
In-Reply-To: <551590@nixpkgs.nixlore.dev>
References: <551590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551590/commits/76900bb129686822df431b7e9bfedd113e7f9f4c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/gt/gtkclipblock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtkclipblock/package.nix b/pkgs/by-name/gt/gtkclipblock/package.nix
index b3ceeb108e48..a2a8e9df113c 100644
--- a/pkgs/by-name/gt/gtkclipblock/package.nix
+++ b/pkgs/by-name/gt/gtkclipblock/package.nix
@@ -6,7 +6,6 @@
   cmake,
   ninja,
   pkg-config,
-  gtk2,
   gtk3,
   gtk4,
 }:
@@ -40,11 +39,12 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    gtk2
     gtk3
     gtk4
   ];
 
+  mesonFlags = [ (lib.mesonEnable "gtk2" false) ];
+
   postPatch = ''
     substituteInPlace subprojects/funchook-helper/subprojects/funchook/CMakeLists.txt \
       --replace "GIT_REPOSITORY https://github.com/gdabah/distorm.git" "SOURCE_DIR ${distorm-src}"
