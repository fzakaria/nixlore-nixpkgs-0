From: "ritishDas" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: refactor
Date: Mon, 01 Jun 2026 08:25:46 +0000
Message-ID: <526660.patch.e714aed6983b@nixpkgs.nixlore.dev>
In-Reply-To: <526660@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660/commits/e714aed6983b7fa2e00de2ec38cb991ca86dfd37
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yaak: refactor

yaak:refactor

yaak: refactor
---
 pkgs/by-name/ya/yaak/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 61e5b734b3ab..ae1d3786afcb 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -18,6 +18,8 @@
   librsvg,
   gdk-pixbuf,
   adwaita-icon-theme,
+  gsettings-desktop-schemas,
+  dconf,
   protobuf,
   perl,
   makeWrapper,
@@ -77,6 +79,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
+    gsettings-desktop-schemas
+    dconf
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -138,6 +142,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       popd
     '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/yaak-app \
+      --inherit-argv0 \
+      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1 \
+      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 1
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
