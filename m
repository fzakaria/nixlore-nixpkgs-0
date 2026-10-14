From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/56] fluxer-app-proxy, fluxer-gateway: wrapper script to set env vars
Date: Wed, 14 Oct 2026 17:10:48 +0000
Message-ID: <574069.patch.63276dba31f1@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/63276dba31f1a1c8e9a2d97ffcafd5361c42f6cc
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/app-proxy.nix |  8 ++++++--
 pkgs/servers/web-apps/fluxer/gateway.nix   | 13 +++++++++----
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/app-proxy.nix b/pkgs/servers/web-apps/fluxer/app-proxy.nix
index 84a734855921..b86dcaacd794 100644
--- a/pkgs/servers/web-apps/fluxer/app-proxy.nix
+++ b/pkgs/servers/web-apps/fluxer/app-proxy.nix
@@ -135,6 +135,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     mkdir -p $out/share/fluxer-app-proxy
     cp -r fluxer_app/dist/* $out/share/fluxer-app-proxy
+
+    mv $out/share/fluxer_app_proxy $out/share/fluxer_app_proxy-unwrapped
+    makeWrapper \
+      $out/share/fluxer_app_proxy-unwrapped \
+      $out/share/fluxer_app_proxy \
+      --set-default FLUXER_STATIC_DIR $out/share/fluxer-app-proxy
   '';
 
   meta = {
@@ -147,8 +153,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
-    # Execution note:
-    # set FLUXER_STATIC_DIR=$out/share/fluxer-app-proxy
     mainProgram = "fluxer_app_proxy";
   };
 })
diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index f35128e4dcbc..3eb2a88281e8 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -119,15 +119,20 @@ beamPackages.rebar3Relx {
       cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
     '';
 
+  postInstall = ''
+    mv $out/fluxer_gateway $out/fluxer_gateway-unwrapped
+    makeWrapper \
+      $out/fluxer_gateway-unwrapped \
+      $out/fluxer_gateway \
+      --set-default RELX_OUT_FILE_PATH '$(mktemp -d)' \
+      --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1
+  '';
+
   meta = {
     description = "Realtime gateway for Fluxer, a free and open source instant messaging and VoIP chat app";
     license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
-    # Execution notes:
-    # The following env vars are required for the program to start with a non-arcane error:
-    # - RELX_OUT_FILE_PATH, some writeable directory
-    # - FLUXER_ERLANG_NODE_NAME, name@fqdn or name@ip
     mainProgram = "fluxer_gateway";
   };
 }
