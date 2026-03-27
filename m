From: "Kasifrasi" <73264146+Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] readest: fix login and UI issues
Date: Fri, 27 Mar 2026 19:21:29 +0000
Message-ID: <504206.patch.c167d22ab810@nixpkgs.nixlore.dev>
In-Reply-To: <504206@nixpkgs.nixlore.dev>
References: <504206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504206/commits/c167d22ab81020633a87c555679e5cb8a76c78d4
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added glib-networking and cacert to fix the 'TLS support is not available' error during Supabase login. Added gsettings-desktop-schemas and adwaita-icon-theme to ensure proper GTK icon rendering.
---
 pkgs/by-name/re/readest/package.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index d443c523d059..09e4419746a1 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -18,6 +18,10 @@
   moreutils,
   jq,
   gst_all_1,
+  glib-networking,
+  cacert,
+  gsettings-desktop-schemas,
+  adwaita-icon-theme,
 
   # NOTE: this is enabled by default for better compatibility, but it may slow
   # down performance.
@@ -83,6 +87,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk3
     librsvg
     openssl
+    glib-networking
+    cacert
+    gsettings-desktop-schemas
+    adwaita-icon-theme
     # TTS
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
@@ -95,7 +103,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpm setup-vendors
   '';
 
-  preFixup = lib.optionalString withNvidiaFix ''
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set GIO_EXTRA_MODULES "${glib-networking}/lib/gio/modules"
+      --set NIX_SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
+    )
+  ''
+  + lib.optionalString withNvidiaFix ''
     # fix Nvidia issues with Tauri
     # https://github.com/tauri-apps/tauri/issues/9394
     # https://github.com/tauri-apps/tauri/issues/9304
@@ -112,7 +126,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/readest/readest/releases/tag/v${finalAttrs.version}";
     mainProgram = "readest";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ eljamm ];
+    maintainers = with lib.maintainers; [
+      eljamm
+      kasifrasi
+    ];
     platforms = lib.platforms.linux;
   };
 })
