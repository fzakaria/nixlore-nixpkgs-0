From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/56] fluxer-app-proxy: use makeWrapper instead of makeBinaryWrapper for env var default
Date: Wed, 14 Oct 2026 17:10:53 +0000
Message-ID: <574069.patch.6a09c0b29b79@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/6a09c0b29b79b330abdeead6714fa73ae54d96ba
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/app-proxy.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index 0ce758b5637f..5b5e89d40d90 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -9,7 +9,7 @@
   lld,
   brotli,
   buildWasmBindgenCli,
-  makeBinaryWrapper,
+  makeWrapper,
   pnpmConfigHook,
   pkg-config,
   fetchPnpmDeps,
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.BUNDLE_LOCAL_ASSETS = true;
 
   nativeBuildInputs = [
-    makeBinaryWrapper
+    makeWrapper
     nodejs
     pnpm
     pnpmConfigHook
