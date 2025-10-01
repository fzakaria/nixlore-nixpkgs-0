From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] _90secondportraits: add patch for Love 11 support
Date: Wed, 01 Oct 2025 17:30:10 +0000
Message-ID: <447789.patch.09274eb9dff8@nixpkgs.nixlore.dev>
In-Reply-To: <447789@nixpkgs.nixlore.dev>
References: <447789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447789/commits/09274eb9dff83d87eaf4fb68237ea980565d44b6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/games/90secondportraits/default.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix          | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/90secondportraits/default.nix b/pkgs/games/90secondportraits/default.nix
index 96d12f818f31..9226da55f699 100644
--- a/pkgs/games/90secondportraits/default.nix
+++ b/pkgs/games/90secondportraits/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
+  fetchpatch2,
   love,
   makeWrapper,
   makeDesktopItem,
@@ -44,6 +45,14 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch2 {
+      # Love 11 support
+      url = "https://github.com/SimonLarsen/90-Second-Portraits/commit/0ae7ba046f14cef9857fd6c05d9072455097441f.patch?full_index=true";
+      hash = "sha256-/C4gqzwHQqZCuTA/m6WX8mvTxmLxOcHRItVLA3bty3Y=";
+    })
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e39009dfeb3a..e1d8483a4f92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13461,7 +13461,7 @@ with pkgs;
 
   ### GAMES
 
-  _90secondportraits = callPackage ../games/90secondportraits { love = love_0_10; };
+  _90secondportraits = callPackage ../games/90secondportraits { };
 
   inherit (callPackages ../games/fteqw { })
     fteqw
