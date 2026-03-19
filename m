From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/82] nixos/tests: remove firewall configuration
Date: Thu, 19 Mar 2026 06:10:38 +0000
Message-ID: <501226.patch.2038234b230a@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/2038234b230a59d86dd4ca4bb8aadf88ab48ad28
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test merely ensures that machines can reach each other
via ICMP ping. This does not require the firewall to be opened
or disabled.
---
 nixos/tests/nixos-test-driver/containers.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
index f80fca9f5591..7a2363b4ccb9 100644
--- a/nixos/tests/nixos-test-driver/containers.nix
+++ b/nixos/tests/nixos-test-driver/containers.nix
@@ -5,11 +5,9 @@
 
   nodes = {
     n1 = {
-      networking.firewall.enable = false;
       virtualisation.vlans = [ 1 ];
     };
     n2 = {
-      networking.firewall.enable = false;
       virtualisation.vlans = [
         2
       ];
@@ -18,15 +16,12 @@
 
   containers = {
     c1 = {
-      networking.firewall.enable = false;
       virtualisation.vlans = [ 1 ];
     };
     c2 = {
-      networking.firewall.enable = false;
       virtualisation.vlans = [ 2 ];
     };
     c12 = {
-      networking.firewall.enable = false;
       virtualisation.vlans = [
         1
         2
