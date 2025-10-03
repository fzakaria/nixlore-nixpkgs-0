From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/serviio: add option to open firewall ports
Date: Fri, 03 Oct 2025 15:48:08 +0000
Message-ID: <448271.patch.4f67d0e4f842@nixpkgs.nixlore.dev>
In-Reply-To: <448271@nixpkgs.nixlore.dev>
References: <448271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448271/commits/4f67d0e4f84264df6afe634503373b8562d2a48a
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should have open firewall ports and let the user choose if they want to have these ports open or not. :D
---
 nixos/modules/services/misc/serviio.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/serviio.nix b/nixos/modules/services/misc/serviio.nix
index 4553a125418e..dac00fe5d481 100644
--- a/nixos/modules/services/misc/serviio.nix
+++ b/nixos/modules/services/misc/serviio.nix
@@ -39,6 +39,14 @@ in
         '';
       };
 
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for the Serviio Media Server.
+        '';
+      };
+
       dataDir = lib.mkOption {
         type = lib.types.path;
         default = "/var/lib/serviio";
@@ -76,7 +84,7 @@ in
 
     users.groups.serviio = { };
 
-    networking.firewall = {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [
         8895 # serve UPnP responses
         23423 # console
