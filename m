From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugin: move override into package.nix
Date: Sat, 31 Jan 2026 18:58:20 +0000
Message-ID: <485690.patch.a3cc19a766d6@nixpkgs.nixlore.dev>
In-Reply-To: <485690@nixpkgs.nixlore.dev>
References: <485690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485690/commits/a3cc19a766d6bac1a0480982856f57abcce58ada
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugin/package.nix | 7 ++++---
 pkgs/top-level/all-packages.nix   | 4 ----
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index df621a612cf8..4b658c31aef3 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -30,7 +30,8 @@
   sqlite,
   vigra,
   wrapGAppsHook3,
-  wxGTK,
+  wxGTK32,
+  wxGTK' ? wxGTK32,
   zlib,
 }:
 
@@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     panotools
     sqlite
     vigra
-    wxGTK
+    wxGTK'
     zlib
   ];
 
@@ -74,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     wrapGAppsHook3
-    wxGTK
+    wxGTK'
   ];
 
   strictDeps = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 734fce603364..8adfa00400bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10364,10 +10364,6 @@ with pkgs;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
-  hugin = callPackage ../by-name/hu/hugin/package.nix {
-    wxGTK = wxGTK32;
-  };
-
   huggle = libsForQt5.callPackage ../applications/misc/huggle { };
 
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
