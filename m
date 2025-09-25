From: "Kaeeraa" <kaeeraa@nebula-nook.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop: fix webkit render and crash
Date: Thu, 25 Sep 2025 18:24:13 +0000
Message-ID: <446114.patch.272e6584df51@nixpkgs.nixlore.dev>
In-Reply-To: <446114@nixpkgs.nixlore.dev>
References: <446114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446114/commits/272e6584df5175549d9f9dae884d14cbd7a525f7
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit wraps binary with `WEBKIT_DISABLE_DMABUF_RENDERER=1` environment variable
---
 .../instant-messengers/telegram/telegram-desktop/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 96b84b979a89..30e9ce7232e3 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -14,6 +14,7 @@
   libjxl,
   wrapGAppsHook3,
   wrapQtAppsHook,
+  makeBinaryWrapper,
   glib-networking,
   webkitgtk_4_1,
   withWebkit ? true,
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withWebkit [
     wrapGAppsHook3
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -75,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
       wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
+      wrapProgram $out/bin/AyuGram --set WEBKIT_DISABLE_DMABUF_RENDERER enable
       substituteInPlace $out/share/dbus-1/services/* \
         --replace-fail "$unwrapped" "$out"
     '';
