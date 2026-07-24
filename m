From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: add option to open VR streaming ports in firewall
Date: Fri, 24 Jul 2026 21:32:37 +0000
Message-ID: <545400.patch.179c7c33659c@nixpkgs.nixlore.dev>
In-Reply-To: <545400@nixpkgs.nixlore.dev>
References: <545400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545400/commits/179c7c33659c57ea8bf04f68ded7920dd013f5d6
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To do VR streaming with Remote Rlay, these two ports need to be open in addition to the others (see https://help.steampowered.com/en/faqs/view/3E3D-BE6B-787D-A5D2).
---
 nixos/modules/programs/steam.nix | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 6b9cb8767dc3..3cd5a5c9692c 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -131,12 +131,21 @@ in
       '';
     };
 
-    remotePlay.openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Open ports in the firewall for Steam Remote Play.
-      '';
+    remotePlay = {
+      vr.openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for VR streaming.
+        '';
+      };
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for Steam Remote Play.
+        '';
+      };
     };
 
     dedicatedServer.openFirewall = lib.mkOption {
@@ -255,6 +264,13 @@ in
         ];
       })
 
+      (lib.mkIf cfg.remotePlay.vr.openFirewall {
+        allowedUDPPorts = [
+          10400
+          10401
+        ];
+      })
+
       (lib.mkIf cfg.dedicatedServer.openFirewall {
         allowedTCPPorts = [ 27015 ]; # SRCDS Rcon port
         allowedUDPPorts = [ 27015 ]; # Gameplay traffic
