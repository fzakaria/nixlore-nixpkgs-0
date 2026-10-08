From: =?utf-8?q?=C3=89ric_Gillet?= <e+github1690@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/geth: Update supported networks
Date: Thu, 08 Oct 2026 17:03:09 +0000
Message-ID: <571799.patch.a5830948671c@nixpkgs.nixlore.dev>
In-Reply-To: <571799@nixpkgs.nixlore.dev>
References: <571799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571799/commits/a5830948671ccd6187e9d2173e8480710f9b57f4
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://geth.ethereum.org/docs/fundamentals/command-line-options
https://github.com/ethereum/go-ethereum/pull/35591
---
 nixos/modules/services/blockchain/ethereum/geth.nix | 4 +++-
 nixos/tests/geth.nix                                | 6 +++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
index e9405ee4bacf..a64d3b670975 100644
--- a/nixos/modules/services/blockchain/ethereum/geth.nix
+++ b/nixos/modules/services/blockchain/ethereum/geth.nix
@@ -126,8 +126,10 @@ let
         network = lib.mkOption {
           type = lib.types.nullOr (
             lib.types.enum [
-              "holesky"
+              "dev"
+              "hoodi"
               "sepolia"
+              "mainnet"
             ]
           );
           default = null;
diff --git a/nixos/tests/geth.nix b/nixos/tests/geth.nix
index 37d55cfe697e..247ec5f59447 100644
--- a/nixos/tests/geth.nix
+++ b/nixos/tests/geth.nix
@@ -15,10 +15,10 @@
         };
       };
 
-      services.geth."holesky" = {
+      services.geth."hoodi" = {
         enable = true;
         port = 30304;
-        network = "holesky";
+        network = "hoodi";
         http = {
           enable = true;
           port = 18545;
@@ -48,7 +48,7 @@
     start_all()
 
     machine.wait_for_unit("geth-mainnet.service")
-    machine.wait_for_unit("geth-holesky.service")
+    machine.wait_for_unit("geth-hoodi.service")
     machine.wait_for_unit("geth-sepolia.service")
     machine.wait_for_open_port(8545)
     machine.wait_for_open_port(18545)
