From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/44] treewide: switch to KF6 version of plasma-wayland-protocols
Date: Sun, 26 Apr 2026 12:56:35 +0000
Message-ID: <513691.patch.31af3b1ec6fd@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/31af3b1ec6fd69f725f4ea3950a7d00ee4534264
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kguiaddons.nix | 4 ++--
 pkgs/development/libraries/kde-frameworks/kwayland.nix   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kguiaddons.nix b/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
index f86b9a31f87d..26f5dff9eff0 100644
--- a/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
+++ b/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
@@ -7,7 +7,7 @@
   qtbase,
   qtx11extras,
   wayland,
-  plasma-wayland-protocols,
+  kdePackages,
 }:
 
 mkDerivation {
@@ -24,7 +24,7 @@ mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
-    plasma-wayland-protocols
+    kdePackages.plasma-wayland-protocols
   ];
   propagatedBuildInputs = [ qtbase ];
 
diff --git a/pkgs/development/libraries/kde-frameworks/kwayland.nix b/pkgs/development/libraries/kde-frameworks/kwayland.nix
index 014ee813cfbd..4dcbe5391a85 100644
--- a/pkgs/development/libraries/kde-frameworks/kwayland.nix
+++ b/pkgs/development/libraries/kde-frameworks/kwayland.nix
@@ -4,7 +4,7 @@
   lib,
   extra-cmake-modules,
   wayland-scanner,
-  plasma-wayland-protocols,
+  kdePackages,
   qtbase,
   wayland,
   wayland-protocols,
@@ -26,7 +26,7 @@ mkDerivation {
     wayland-scanner
   ];
   buildInputs = [
-    plasma-wayland-protocols
+    kdePackages.plasma-wayland-protocols
     wayland
     wayland-protocols
   ];
