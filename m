From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/56] fluxer-gateway: use wrapProgram instead of makeWrapper
Date: Wed, 14 Oct 2026 17:10:56 +0000
Message-ID: <574069.patch.dc347475c0ac@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/dc347475c0ac63cbe03245afe62ab3c10b662790
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/gateway.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index ee44314f5ef8..f6dc29147d0e 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -128,12 +128,15 @@ beamPackages.rebar3Relx {
     '';
 
   postFixup = ''
-    mv $out/bin/fluxer_gateway $out/bin/fluxer_gateway-unwrapped
-    makeWrapper \
-      $out/bin/fluxer_gateway-unwrapped \
-      $out/bin/fluxer_gateway \
+    wrapProgram $out/bin/fluxer_gateway \
       --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
       --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
+      --prefix PATH : "${
+        lib.mkBinPath [
+          coreutils
+          gawk
+        ]
+      }"
 
     install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer_gateway-entrypoint
     substituteInPlace $out/bin/fluxer_gateway-entrypoint \
