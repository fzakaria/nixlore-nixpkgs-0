From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: add onion service unix sockets to BindPaths
Date: Sun, 07 Sep 2025 11:15:58 +0000
Message-ID: <440889.patch.16a1b0e53160@nixpkgs.nixlore.dev>
In-Reply-To: <440889@nixpkgs.nixlore.dev>
References: <440889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440889/commits/16a1b0e53160fd26cd778bedfa9cfe23848c07bc
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up an onion service with a UNIX socket with
`services.tor.relay.onionServices.<name>.target.unix` didn't work out
of the box because the tor service runs within an isolated root.
This adds the missing path binding to make this work.
---
 nixos/modules/services/security/tor.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 3d5c817532e5..219458870472 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1410,7 +1410,14 @@ in
         RootDirectoryStartOnly = true;
         #InaccessiblePaths = [ "-+${runDir}/root" ];
         UMask = "0066";
-        BindPaths = [ stateDir ];
+        BindPaths = [
+          stateDir
+        ]
+        ++ lib.catAttrs "unix" (
+          lib.catAttrs "target" (
+            lib.concatMap (onionService: onionService.map) (lib.attrValues cfg.relay.onionServices)
+          )
+        );
         BindReadOnlyPaths = [
           builtins.storeDir
           "/etc"
