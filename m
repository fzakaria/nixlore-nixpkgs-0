From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/lasuite-meet: run in container
Date: Sat, 23 May 2026 23:04:33 +0000
Message-ID: <523481.patch.2cad0483e0fc@nixpkgs.nixlore.dev>
In-Reply-To: <523481@nixpkgs.nixlore.dev>
References: <523481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523481/commits/2cad0483e0fc5502ed787743c7d2a9cbe55383d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/lasuite-meet.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/web-apps/lasuite-meet.nix b/nixos/tests/web-apps/lasuite-meet.nix
index 4df15e79ecc7..748198635a91 100644
--- a/nixos/tests/web-apps/lasuite-meet.nix
+++ b/nixos/tests/web-apps/lasuite-meet.nix
@@ -8,11 +8,9 @@ in
   name = "lasuite-meet";
   meta.maintainers = with lib.maintainers; [ soyouzpanda ];
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
-      virtualisation.memorySize = 4 * 1024;
-
       networking.hosts."127.0.0.1" = [ domain ];
 
       environment.systemPackages = with pkgs; [ jq ];
