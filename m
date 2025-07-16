From: "copilot-swe-agent[bot]" <198982749+Copilot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add enableNginx option to tailscale-derper service
Date: Wed, 16 Jul 2025 09:25:04 +0000
Message-ID: <425734.patch.503b00e071af@nixpkgs.nixlore.dev>
In-Reply-To: <425734@nixpkgs.nixlore.dev>
References: <425734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425734/commits/503b00e071af644a0e3185c783fe1529e1b8f029
X-GitHub-Login: moonsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: moonsn <6897588+moonsn@users.noreply.github.com>
---
 .../services/networking/tailscale-derper.nix        | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
index 43a898465ef2..5a5f27691fbb 100644
--- a/nixos/modules/services/networking/tailscale-derper.nix
+++ b/nixos/modules/services/networking/tailscale-derper.nix
@@ -20,6 +20,15 @@ in
         description = "Domain name under which the derper server is reachable.";
       };
 
+      enableNginx = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to enable nginx reverse proxy for derper.
+          When enabled, nginx will proxy requests to the derper service.
+        '';
+      };
+
       openFirewall = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -61,12 +70,12 @@ in
 
   config = lib.mkIf cfg.enable {
     networking.firewall = lib.mkIf cfg.openFirewall {
-      # port 80 and 443 are opened by nginx already
+      # port 80 and 443 are opened by nginx already when enableNginx is true
       allowedUDPPorts = [ cfg.stunPort ];
     };
 
     services = {
-      nginx = {
+      nginx = lib.mkIf cfg.enableNginx {
         enable = true;
         virtualHosts."${cfg.domain}" = {
           addSSL = true; # this cannot be forceSSL as derper sends some information over port 80, too.
