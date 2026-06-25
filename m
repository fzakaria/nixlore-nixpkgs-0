From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] transmission_4: drop numerical suffix from enableGTK attr
Date: Thu, 25 Jun 2026 19:25:38 +0000
Message-ID: <535369.patch.f79bbbb1b352@nixpkgs.nixlore.dev>
In-Reply-To: <535369@nixpkgs.nixlore.dev>
References: <535369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535369/commits/f79bbbb1b3526d215f5033d837b0c181856651c3
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are going to maintain only one major version of the graphic
libraries from now on, simplify naming for consistency.
---
 pkgs/by-name/tr/transmission_4-gtk/package.nix |  2 +-
 pkgs/by-name/tr/transmission_4/package.nix     | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/transmission_4-gtk/package.nix b/pkgs/by-name/tr/transmission_4-gtk/package.nix
index 697c50dbf572..d4840aca93a8 100644
--- a/pkgs/by-name/tr/transmission_4-gtk/package.nix
+++ b/pkgs/by-name/tr/transmission_4-gtk/package.nix
@@ -1,3 +1,3 @@
 { transmission_4 }:
 
-transmission_4.override { enableGTK4 = true; }
+transmission_4.override { enableGTK = true; }
diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index d7c171a163cb..96a9b6da8a43 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -24,7 +24,7 @@
   dht,
   libnatpmp,
   # Build options
-  enableGTK4 ? false,
+  enableGTK ? false,
   gtkmm4,
   libpthread-stubs,
   libayatana-appindicator,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (cmakeBool "ENABLE_CLI" enableCli)
     (cmakeBool "ENABLE_DAEMON" enableDaemon)
-    (cmakeBool "ENABLE_GTK" enableGTK4)
+    (cmakeBool "ENABLE_GTK" enableGTK)
     (cmakeBool "ENABLE_MAC" enableMac)
     (cmakeBool "ENABLE_QT" enableQt)
     (cmakeBool "INSTALL_LIB" installLib)
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     python3
   ]
-  ++ optionals enableGTK4 [ wrapGAppsHook4 ]
+  ++ optionals enableGTK [ wrapGAppsHook4 ]
   ++ optionals enableQt [ qt6Packages.wrapQtAppsHook ]
   ++ optionals enableMac [
     ibtool
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
       qtsvg
     ]
   )
-  ++ optionals enableGTK4 [
+  ++ optionals enableGTK [
     gtkmm4
     libpthread-stubs
     libayatana-appindicator
@@ -222,7 +222,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram =
       if enableQt then
         "transmission-qt"
-      else if enableGTK4 then
+      else if enableGTK then
         "transmission-gtk"
       else if enableMac then
         "transmission-mac"
