From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/59] kgeotag: switch to Qt6
Date: Sat, 02 Aug 2025 07:02:06 +0000
Message-ID: <430298.patch.66dc5c81d4e5@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/66dc5c81d4e5f7b81b388bf2e71eb2d9024a9641
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kg/kgeotag/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
index ab6174f8dd43..9e29ba873586 100644
--- a/pkgs/by-name/kg/kgeotag/package.nix
+++ b/pkgs/by-name/kg/kgeotag/package.nix
@@ -1,33 +1,34 @@
 {
   stdenv,
   cmake,
-  extra-cmake-modules,
   fetchFromGitLab,
   lib,
-  libsForQt5,
+  kdePackages,
+  qt6,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "kgeotag";
-  version = "1.7.0";
+  version = "1.8.0-unstable-2025-07-25";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "kgeotag";
     owner = "graphics";
-    rev = "v${version}";
-    hash = "sha256-/NYAR/18Dh+fphCBz/zFWj/xqEl28e77ZtV8LlcGyMI=";
+    rev = "b2b140e8f72ab37bad3729bea527203324d12131";
+    hash = "sha256-jUcKm4IPQt2JiZUmIjMJ9EG0kDjzoPGjzBPMHZ6j9lM=";
   };
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.libkexiv2
-    libsForQt5.marble
+    kdePackages.libkexiv2
+    kdePackages.marble
+    qt6.qtwebengine
   ];
 
   meta = with lib; {
