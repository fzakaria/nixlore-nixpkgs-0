From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/56] fluxer-app-proxy: fix install paths
Date: Wed, 14 Oct 2026 17:10:51 +0000
Message-ID: <574069.patch.c26cee3a09a3@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/c26cee3a09a30a3acdec9a83ce155b4f8191b8dc
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/app-proxy.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index b86dcaacd794..7442afb95905 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -133,14 +133,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    mkdir -p $out/share/fluxer-app-proxy
-    cp -r fluxer_app/dist/* $out/share/fluxer-app-proxy
+    mkdir -p $out/share/fluxer_app_proxy
+    cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
 
-    mv $out/share/fluxer_app_proxy $out/share/fluxer_app_proxy-unwrapped
+    mv $out/bin/fluxer_app_proxy $out/bin/fluxer_app_proxy-unwrapped
     makeWrapper \
-      $out/share/fluxer_app_proxy-unwrapped \
-      $out/share/fluxer_app_proxy \
-      --set-default FLUXER_STATIC_DIR $out/share/fluxer-app-proxy
+      $out/bin/fluxer_app_proxy-unwrapped \
+      $out/bin/fluxer_app_proxy \
+      --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
   '';
 
   meta = {
