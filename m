From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/56] fluxer-gateway: include startup script
Date: Wed, 14 Oct 2026 17:10:50 +0000
Message-ID: <574069.patch.8c800c28ff4b@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/8c800c28ff4be802625b6f0b0849abba64aaf49b
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/gateway.nix | 28 ++++++++++++++++++------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/gateway.nix b/pkgs/servers/web-apps/fluxer/gateway.nix
index 3eb2a88281e8..5d487ef26ada 100644
--- a/pkgs/servers/web-apps/fluxer/gateway.nix
+++ b/pkgs/servers/web-apps/fluxer/gateway.nix
@@ -2,7 +2,10 @@
   rustPlatform,
   fetchFromGitHub,
   runCommand,
+  makeWrapper,
   cacert,
+  coreutils,
+  gawk,
   git,
   beamMinimal28Packages,
   cargo,
@@ -68,6 +71,12 @@ beamPackages.rebar3Relx {
     cargo
     rustc
     rustPlatform.cargoSetupHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    coreutils
+    gawk
   ];
 
   checkouts =
@@ -119,13 +128,18 @@ beamPackages.rebar3Relx {
       cp ${zstdStatic.out}/lib/libzstd.a _checkouts/ezstd/_build/deps/zstd/lib
     '';
 
-  postInstall = ''
-    mv $out/fluxer_gateway $out/fluxer_gateway-unwrapped
+  postFixup = ''
+    mv $out/bin/fluxer_gateway $out/bin/fluxer_gateway-unwrapped
     makeWrapper \
-      $out/fluxer_gateway-unwrapped \
-      $out/fluxer_gateway \
-      --set-default RELX_OUT_FILE_PATH '$(mktemp -d)' \
-      --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1
+      $out/bin/fluxer_gateway-unwrapped \
+      $out/bin/fluxer_gateway \
+      --set-default FLUXER_ERLANG_NODE_NAME fluxer-gateway@127.0.0.1 \
+      --run 'export RELX_OUT_FILE_PATH="''${RELX_OUT_FILE_PATH:-$(mktemp -d)}"' \
+
+    install --mode=0755 scripts/docker_entrypoint.sh $out/bin/fluxer_gateway-entrypoint
+    substituteInPlace $out/bin/fluxer_gateway-entrypoint \
+      --replace-fail "#!/usr/bin/env sh" "#!${lib.getExe bash}" \
+      --replace-fail "/opt/fluxer_gateway/bin/fluxer_gateway" "$out/bin/fluxer_gateway"
   '';
 
   meta = {
@@ -133,6 +147,6 @@ beamPackages.rebar3Relx {
     license = lib.licenses.agpl3Plus;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer_gateway";
+    mainProgram = "fluxer_gateway-entrypoint";
   };
 }
