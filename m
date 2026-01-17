From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sat, 17 Jan 2026 23:52:35 +0000
Message-ID: <481022.c3764495140@nixpkgs.nixlore.dev>
In-Reply-To: <481022@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#issuecomment-3764495140
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow... There's a package falling back to bundled copies of frameworks on Darwin currently, can you check whether it works with nixpkgs frameworks with your changes?
```
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 85597e015e99..d4dd8cca456f 100644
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
@@ -36,16 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtimageformats
     qtsvg
+    kimageformats
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    kimageformats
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
index 0d93c3d9b056..8194c53b30a3 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     qtbase
     qtsvg
+    kcoreaddons
     lz4
     xxHash
     ffmpeg_6
@@ -84,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     protobuf
     qtwayland
-    kcoreaddons
     hunspell
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
