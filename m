From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] telegram-desktop: move {qt,k}imageformats to wrapper
Date: Tue, 12 Aug 2025 19:38:13 +0000
Message-ID: <433177.patch.f0943e30806e@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177/commits/f0943e30806e6ba69d6815def8d40cae83a8eb0f
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they aren't needed on build-time

(cherry picked from commit f824d91fdff6842bf2883e8975643be26ccac5d6)
---
 .../instant-messengers/telegram/telegram-desktop/default.nix  | 2 ++
 .../telegram/telegram-desktop/unwrapped.nix                   | 4 ----
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index cbd103689659..0b5f1d3a96d7 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -8,6 +8,7 @@
   qtimageformats,
   qtsvg,
   qtwayland,
+  kimageformats,
   wrapGAppsHook3,
   wrapQtAppsHook,
   glib-networking,
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtimageformats
     qtsvg
+    kimageformats
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     qtwayland
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 584938ec185e..dfc9e6455a1d 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -10,9 +10,7 @@
   python3,
   tdlib,
   tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
-  kimageformats,
   qtbase,
-  qtimageformats,
   qtsvg,
   qtwayland,
   kcoreaddons,
@@ -81,7 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qtbase
-    qtimageformats
     qtsvg
     lz4
     xxHash
@@ -97,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     ada
     (tdlib.override { tde2eOnly = true; })
-    kimageformats
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     protobuf
