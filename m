From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-10-15 -> 0-unstable-2025-11-11
Date: Tue, 21 Oct 2025 21:07:47 +0000
Message-ID: <454352.patch.ccc5633ebed9@nixpkgs.nixlore.dev>
In-Reply-To: <454352@nixpkgs.nixlore.dev>
References: <454352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454352/commits/ccc5633ebed907e37601ade116563ad6a69e3f81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 5edd5ba5ac07..1aaf0ed208c8 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -1,31 +1,33 @@
 {
   lib,
-  stdenv,
+  gcc15Stdenv,
   fetchFromGitHub,
   gtk3,
   jansson,
   luajit,
+  meson,
+  ninja,
   pkg-config,
   unstableGitUpdater,
   wrapGAppsHook3,
-  xxd,
 }:
 
-stdenv.mkDerivation {
+gcc15Stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-10-15";
+  version = "0-unstable-2025-11-11";
 
   src = fetchFromGitHub {
-    owner = "wins1ey";
+    owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "7628922ba2c6b6a9e6d6d144b55d20479d7ceeb3";
-    hash = "sha256-3UXDHmcW6lxXGno5ijG6OlQ58F1z/J2O8S1y2O+7+p4=";
+    rev = "1a149e2d6d02c456e787bffc07b3c7ca67d7bd44";
+    hash = "sha256-EEYocgSKgQsGxJfyRYsfTGFmR8+TWPOLfOKjv6uXKuU=";
   };
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
     wrapGAppsHook3
-    xxd
   ];
 
   buildInputs = [
@@ -34,12 +36,10 @@ stdenv.mkDerivation {
     luajit
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
-
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
-    homepage = "https://github.com/wins1ey/LibreSplit";
+    homepage = "https://github.com/LibreSplitDev/LibreSplit";
     description = "Speedrun timer with auto splitting and load removal for Linux";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
