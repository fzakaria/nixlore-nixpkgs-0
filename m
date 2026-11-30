From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] telegram-desktop: 7.4.4 -> 7.5.1
Date: Mon, 30 Nov 2026 02:27:41 +0000
Message-ID: <595331.patch.018c471b0813@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/018c471b081322d6cf0d846663b6b80adfd05638
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v7.4.4...v7.5.1

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v7.5.1

Assisted-by: GPT-6.2-Astra
---
 .../telegram/telegram-desktop/default.nix     | 21 +++++++---
 .../telegram-desktop-opus-dred.patch          | 10 +++++
 .../telegram/telegram-desktop/unwrapped.nix   | 40 ++++++++++++++++---
 3 files changed, 60 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-opus-dred.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 67f074899154..9ac8c84459e1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -11,9 +11,11 @@
   kimageformats,
   wrapGAppsHook3,
   wrapQtAppsHook,
+  enchant_2,
   geoclue2,
   glib-networking,
   webkitgtk_4_1,
+  libpulseaudio,
   withWebkit ? true,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -42,19 +44,25 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
   ];
 
-  qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix"
     "LD_LIBRARY_PATH"
     ":"
-    (lib.makeLibraryPath [
-      geoclue2
-      webkitgtk_4_1
-    ])
+    (lib.makeLibraryPath (
+      [
+        geoclue2
+        enchant_2
+        libpulseaudio
+      ]
+      ++ lib.optionals withWebkit [
+        webkitgtk_4_1
+      ]
+    ))
   ];
 
   dontUnpack = true;
   dontWrapGApps = true;
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+  dontWrapQtApps = true;
 
   installPhase = ''
     runHook preInstall
@@ -71,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapQtApp "$out/bin/${finalAttrs.meta.mainProgram}"
       substituteInPlace $out/share/dbus-1/services/* \
         --replace-fail "$unwrapped" "$out"
     '';
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-opus-dred.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-opus-dred.patch
new file mode 100644
index 000000000000..e6810d435521
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-opus-dred.patch
@@ -0,0 +1,10 @@
+--- a/Telegram/cmake/lib_tgcalls.cmake
++++ b/Telegram/cmake/lib_tgcalls.cmake
+@@ -239,7 +239,6 @@
+     WEBRTC_APP_TDESKTOP
+     RTC_ENABLE_H265
+     RTC_ENABLE_VP9
+-    TGCALLS_ENABLE_OPUS_DRED
+ )
+
+ if (APPLE)
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 8040a301cf3e..5f5ab8153587 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchFromGitHub,
   callPackage,
+  rustPlatform,
+  cargo,
+  rustc,
   pkg-config,
   cmake,
   ninja,
@@ -27,9 +30,13 @@
   rnnoise,
   microsoft-gsl,
   boost,
-  ada,
   pango,
+  libpulseaudio,
   tlottie,
+  tinyasr,
+  tinylid,
+  tmath,
+  tmarkdown,
   libfido2,
   libavif,
   libheif,
@@ -50,14 +57,30 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "7.4.4";
+  version = "7.5.1";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-qZx3zNIc1sehz1zi4lnDHB/9rO8SJ3Ovjhog2aXTbgg=";
+    hash = "sha256-v49U8cbRuM8eNT9H3VzxsjYT46vdtGBVmy1WxCceq9I=";
+  };
+
+  patches = [
+    ./telegram-desktop-opus-dred.patch
+  ];
+
+  cargoRoot = "Telegram/ThirdParty/twidget/rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
   };
 
   postPatch = ''
@@ -68,6 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
     cmake
     ninja
     python3
@@ -94,10 +120,13 @@ stdenv.mkDerivation (finalAttrs: {
     tg_owt
     microsoft-gsl
     boost
-    ada
     libfido2
     (tdlib.override { tde2eOnly = true; })
     tlottie
+    tinyasr
+    tinylid
+    tmath
+    tmarkdown
     wallet-engine
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -106,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     kcoreaddons
     hunspell
     pango
+    libpulseaudio
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_15
@@ -148,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
       the MTProto secure protocol.
     '';
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     homepage = "https://desktop.telegram.org/";
     changelog = "https://github.com/telegramdesktop/tdesktop/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ nickcao ];
