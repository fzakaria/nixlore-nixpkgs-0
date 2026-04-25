From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages: fix a lot of failures under darwin sandbox
Date: Sat, 25 Apr 2026 21:13:26 +0000
Message-ID: <513476.patch.7b1e626a2bb2@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476/commits/7b1e626a2bb2eb2f4f78443b15b48970d4819d3b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix  | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index bdab68723322..710db8b53557 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -252,6 +252,42 @@ self: super:
     # Tests fail on macOS https://github.com/mrkkrp/zip/issues/112
     zip = dontCheck super.zip;
 
+    inherit
+      (lib.mapAttrs (
+        _:
+        overrideCabal (drv: {
+          __darwinAllowLocalNetworking = true;
+        })
+      ) super)
+      cisco-spark-api
+      context-http-client
+      context-wai-middleware
+      haskell-bee-redis
+      http-client-websockets
+      http-io-streams
+      katip-wai
+      keter
+      monad-metrics-extensible
+      mysql-haskell
+      network-transport-tcp
+      network-wait
+      om-socket
+      polysemy-webserver
+      port-utils
+      servant-hmac-auth
+      servant-prometheus
+      sydtest-servant
+      sydtest-wai
+      sydtest-yesod
+      wai-app-file-cgi
+      wai-make-assets
+      wai-token-bucket-ratelimiter
+      webex-teams-api
+      webex-teams-pipes
+      ws-chans
+      zeromq4-haskell
+      ;
+
     dap = overrideCabal (drv: {
       __darwinAllowLocalNetworking = true;
     }) super.dap;
