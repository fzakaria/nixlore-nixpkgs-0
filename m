From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/56] fluxer-app-proxy: use wrapProgram instead of makeWrapper
Date: Wed, 14 Oct 2026 17:10:58 +0000
Message-ID: <574069.patch.9d7b5062e693@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/9d7b5062e6931b92c3820bac9d633119a32416a8
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/app-proxy.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index 5b5e89d40d90..5f09567d180c 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -135,10 +135,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mkdir -p $out/share/fluxer_app_proxy
     cp -r fluxer_app/dist/* $out/share/fluxer_app_proxy
 
-    mv $out/bin/fluxer_app_proxy $out/bin/fluxer_app_proxy-unwrapped
-    makeWrapper \
-      $out/bin/fluxer_app_proxy-unwrapped \
-      $out/bin/fluxer_app_proxy \
+    wrapProgram $out/bin/fluxer_app_proxy \
       --set-default FLUXER_STATIC_DIR $out/share/fluxer_app_proxy
   '';
 
