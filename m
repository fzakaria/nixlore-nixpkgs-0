From: "moonsn" <moonsn1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rename the option
Date: Wed, 16 Jul 2025 09:25:06 +0000
Message-ID: <425734.patch.32a9e49f637f@nixpkgs.nixlore.dev>
In-Reply-To: <425734@nixpkgs.nixlore.dev>
References: <425734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425734/commits/32a9e49f637fa4ec4cce17d06707b98429ac29b8
X-GitHub-Login: moonsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale-derper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
index 5a5f27691fbb..6e172a40a529 100644
--- a/nixos/modules/services/networking/tailscale-derper.nix
+++ b/nixos/modules/services/networking/tailscale-derper.nix
@@ -20,7 +20,7 @@ in
         description = "Domain name under which the derper server is reachable.";
       };
 
-      enableNginx = lib.mkOption {
+      configureNginx = lib.mkOption {
         type = lib.types.bool;
         default = true;
         description = ''
@@ -70,12 +70,12 @@ in
 
   config = lib.mkIf cfg.enable {
     networking.firewall = lib.mkIf cfg.openFirewall {
-      # port 80 and 443 are opened by nginx already when enableNginx is true
+      # port 80 and 443 are opened by nginx already when configureNginx is true
       allowedUDPPorts = [ cfg.stunPort ];
     };
 
     services = {
-      nginx = lib.mkIf cfg.enableNginx {
+      nginx = lib.mkIf cfg.configureNginx {
         enable = true;
         virtualHosts."${cfg.domain}" = {
           addSSL = true; # this cannot be forceSSL as derper sends some information over port 80, too.
