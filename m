From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/56] fluxer-media-proxy: use wrapProgram instead of makeWrapper
Date: Wed, 14 Oct 2026 17:10:59 +0000
Message-ID: <574069.patch.094a8b20c242@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/094a8b20c2425590230bd89197918fac3c6c994e
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/media-proxy.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/media-proxy.nix b/pkgs/servers/web-apps/fluxer/media-proxy.nix
index 1b4c92b4aa80..e50b107bea04 100644
--- a/pkgs/servers/web-apps/fluxer/media-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/media-proxy.nix
@@ -65,11 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    mv $out/bin/fluxer-media-proxy $out/bin/fluxer-media-proxy_unwrapped
-
-    makeWrapper \
-      $out/bin/fluxer-media-proxy_unwrapped \
-      $out/bin/fluxer-media-proxy \
+    wrapProgram $out/bin/fluxer-media-proxy \
       --suffix LD_PRELOAD : ${jemalloc}/lib/libjemalloc.so \
       --set-default MALLOC_CONF "background_thread:true,metadata_thp:auto,dirty_decay_ms:5000,muzzy_decay_ms:5000" \
       --set-default VIPS_CONCURRENCY 1 \
