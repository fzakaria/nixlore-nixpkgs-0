From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.zigbee2mqtt: use nspawn container
Date: Sun, 24 May 2026 13:50:27 +0000
Message-ID: <523620.patch.679a8a401e76@nixpkgs.nixlore.dev>
In-Reply-To: <523620@nixpkgs.nixlore.dev>
References: <523620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523620/commits/679a8a401e768a42f97e6209ec51bea7be588cbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b4eefdf38e39cc354bc1326ad34741483089489)
---
 nixos/tests/zigbee2mqtt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/zigbee2mqtt.nix b/nixos/tests/zigbee2mqtt.nix
index 9f57d1f70ddc..a9e9ff458029 100644
--- a/nixos/tests/zigbee2mqtt.nix
+++ b/nixos/tests/zigbee2mqtt.nix
@@ -6,7 +6,7 @@
 
 {
   name = "zigbee2mqtt";
-  nodes.machine = {
+  containers.machine = {
     systemd.services.dummy-serial = {
       wantedBy = [
         "multi-user.target"
