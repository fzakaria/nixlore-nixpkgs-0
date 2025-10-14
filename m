From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: fix nix expression for `BindPaths`
Date: Tue, 14 Oct 2025 18:13:07 +0000
Message-ID: <452015.patch.3487e7743fe3@nixpkgs.nixlore.dev>
In-Reply-To: <452015@nixpkgs.nixlore.dev>
References: <452015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452015/commits/3487e7743fe3ec8341ec4d5923c4e864f2db76d0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`BindPaths` would earlier fail to eval under certain configurations due
to a lack of null checking
---
 nixos/modules/services/security/tor.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 219458870472..92410e28a1ed 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1413,9 +1413,13 @@ in
         BindPaths = [
           stateDir
         ]
-        ++ lib.catAttrs "unix" (
-          lib.catAttrs "target" (
-            lib.concatMap (onionService: onionService.map) (lib.attrValues cfg.relay.onionServices)
+        ++ lib.filter (x: x != null) (
+          lib.catAttrs "unix" (
+            lib.filter (x: x != null) (
+              lib.catAttrs "target" (
+                lib.concatMap (onionService: onionService.map) (lib.attrValues cfg.relay.onionServices)
+              )
+            )
           )
         );
         BindReadOnlyPaths = [
