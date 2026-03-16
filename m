From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] telegram-desktop: actually support AVIF/HEIF/JXL on Darwin
Date: Mon, 16 Mar 2026 22:52:54 +0000
Message-ID: <500542.patch.04bdf02400ef@nixpkgs.nixlore.dev>
In-Reply-To: <500542@nixpkgs.nixlore.dev>
References: <500542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500542/commits/04bdf02400ef00d3d0ad6ab72f328d180b349f9f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no sense to supply libraries to the wrapper, they should be unwrapped build inputs so that tdesktop builds the bundled kimageformats code using those libraries

(cherry picked from commit 5bbeebfd807ad926a6cca53f3b5c3f95cc634d1f)
---
 .../telegram/telegram-desktop/default.nix                 | 8 --------
 .../telegram/telegram-desktop/unwrapped.nix               | 6 ++++++
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 85597e015e99..67f074899154 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -9,9 +9,6 @@
   qtsvg,
   qtwayland,
   kimageformats,
-  libavif,
-  libheif,
-  libjxl,
   wrapGAppsHook3,
   wrapQtAppsHook,
   geoclue2,
@@ -41,11 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     kimageformats
     qtwayland
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libavif
-    libheif
-    libjxl
-  ]
   ++ lib.optionals withWebkit [
     glib-networking
   ];
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index e81169ae2ae5..5ea793a77e10 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -28,6 +28,9 @@
   microsoft-gsl,
   boost,
   ada,
+  libavif,
+  libheif,
+  libjxl,
   libicns,
   apple-sdk_15,
   nix-update-script,
@@ -90,6 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_15
     libicns
+    libavif
+    libheif
+    libjxl
   ];
 
   dontWrapQtApps = true;
