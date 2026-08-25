From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnubg: use gtk3
Date: Tue, 25 Aug 2026 04:42:21 +0000
Message-ID: <556306.patch.32476b3cce06@nixpkgs.nixlore.dev>
In-Reply-To: <556306@nixpkgs.nixlore.dev>
References: <556306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556306/commits/32476b3cce06f2b41f5d42b844a0270bd5f5c118
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnubg/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
index 7635e0bad027..27f594a625c0 100644
--- a/pkgs/by-name/gn/gnubg/package.nix
+++ b/pkgs/by-name/gn/gnubg/package.nix
@@ -6,10 +6,11 @@
   flex,
   glib,
   python3,
-  gtk2,
+  gtk3,
   readline,
   copyDesktopItems,
   makeDesktopItem,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,17 +28,18 @@ stdenv.mkDerivation rec {
     python3
     flex
     glib
+    wrapGAppsHook3
   ];
 
   buildInputs = [
-    gtk2
+    gtk3
     readline
   ];
 
   strictDeps = true;
 
   configureFlags = [
-    "--with-gtk"
+    "--with-gtk3"
     "--with--board3d"
   ];
 
