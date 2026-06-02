From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/incus-agent: pin to non-lts
Date: Tue, 02 Jun 2026 17:58:04 +0000
Message-ID: <527231.patch.a48b10102241@nixpkgs.nixlore.dev>
In-Reply-To: <527231@nixpkgs.nixlore.dev>
References: <527231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527231/commits/a48b10102241e188ac561cb2bd9a3397d62ab2db
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

93bfd38a marked incus-lts as unstable, but this means the default
used by incus.agent breaks images. Using the newer agent loader
should in theory be backward compatible with lts v6.
---
 nixos/modules/virtualisation/incus-agent.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/incus-agent.nix b/nixos/modules/virtualisation/incus-agent.nix
index 34c08e8ee014..3952c1d7e06b 100644
--- a/nixos/modules/virtualisation/incus-agent.nix
+++ b/nixos/modules/virtualisation/incus-agent.nix
@@ -7,6 +7,8 @@
 
 let
   cfg = config.virtualisation.incus.agent;
+
+  package = pkgs.incus;
 in
 {
   meta = {
@@ -18,8 +20,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.udev.packages = [ config.virtualisation.incus.package.agent_loader ];
-    systemd.packages = [ config.virtualisation.incus.package.agent_loader ];
+    services.udev.packages = [ package.agent_loader ];
+    systemd.packages = [ package.agent_loader ];
 
     systemd.services.incus-agent = {
       enable = true;
