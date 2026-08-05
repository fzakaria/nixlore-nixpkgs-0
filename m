From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/rosenpass: use systemd-networkd as networking backend
Date: Wed, 05 Aug 2026 20:29:24 +0000
Message-ID: <549663.patch.0c2b525ced3e@nixpkgs.nixlore.dev>
In-Reply-To: <549663@nixpkgs.nixlore.dev>
References: <549663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549663/commits/0c2b525ced3e2003a915d0f44e8ed8aac8fa7c6a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rosenpass.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/rosenpass.nix b/nixos/tests/rosenpass.nix
index ab3207822ea2..f05b7ea17ef1 100644
--- a/nixos/tests/rosenpass.nix
+++ b/nixos/tests/rosenpass.nix
@@ -41,6 +41,7 @@ in
             };
           };
 
+          networking.useNetworkd = true;
           networking.firewall.allowedUDPPorts = [ 9999 ];
 
           systemd.network = {
@@ -72,6 +73,7 @@ in
       server = {
         imports = [ (shared server) ];
 
+        networking.useNetworkd = true;
         networking.firewall.allowedUDPPorts = [ server.wg.listen ];
 
         systemd.network.netdevs."10-${deviceName}" = {
