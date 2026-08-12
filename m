From: "James LaChance" <fatboyxpc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: add UDP port 21820 in service module
Date: Wed, 12 Aug 2026 02:35:15 +0000
Message-ID: <551721.patch.f6d32376c96d@nixpkgs.nixlore.dev>
In-Reply-To: <551721@nixpkgs.nixlore.dev>
References: <551721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551721/commits/f6d32376c96d8a18077a849891dd34c7ce1ba8e8
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pangolin.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 37fb0935be87..c0f905c19342 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -103,7 +103,7 @@ in
         };
       };
 
-      openFirewall = lib.mkEnableOption "opening TCP ports 80 and 443, and UDP port 51820 in the firewall for the Pangolin service(s)";
+      openFirewall = lib.mkEnableOption "opening TCP ports 80 and 443, and UDP ports 21820 and 51820 in the firewall for the Pangolin service(s)";
 
       baseDomain = lib.mkOption {
         type = with lib.types; nullOr str;
@@ -208,7 +208,10 @@ in
         80
         443
       ];
-      allowedUDPPorts = [ 51820 ];
+      allowedUDPPorts = [
+        21820
+        51820
+      ];
     };
 
     users = {
