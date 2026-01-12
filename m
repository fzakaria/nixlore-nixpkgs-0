From: "FlorianSchwarzl" <florian.schwarzl@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cage: add restartIfChanged option
Date: Mon, 12 Jan 2026 14:57:59 +0000
Message-ID: <479381.patch.9e8e1c5c0a1e@nixpkgs.nixlore.dev>
In-Reply-To: <479381@nixpkgs.nixlore.dev>
References: <479381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479381/commits/9e8e1c5c0a1e70890dda8e986132d0e4efdbec34
X-GitHub-Login: FlorianSchwarzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Cage is a compositor for displaying a single app, it is often
desirable to restart the service if said app changes.
---
 nixos/modules/services/wayland/cage.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index a5093b8061ad..c027e9b3d116 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -14,6 +14,13 @@ in
   options.services.cage = {
     enable = mkEnableOption "cage kiosk service";
 
+    restartIfChanged = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = "Whether to restart the 'cage-tty1' service when its configuration changes.";
+    };
+
     user = mkOption {
       type = types.str;
       default = "demo";
@@ -74,7 +81,7 @@ in
       wantedBy = [ "graphical.target" ];
       conflicts = [ "getty@tty1.service" ];
 
-      restartIfChanged = false;
+      restartIfChanged = cfg.restartIfChanged;
       unitConfig.ConditionPathExists = "/dev/tty1";
       serviceConfig = {
         ExecStart = ''
