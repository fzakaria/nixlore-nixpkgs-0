From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/comfyui: add dataDir option
Date: Sun, 16 Aug 2026 11:24:20 +0000
Message-ID: <553291.patch.ae28c254da18@nixpkgs.nixlore.dev>
In-Reply-To: <553291@nixpkgs.nixlore.dev>
References: <553291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553291/commits/ae28c254da18e8ccfe78c967e05f85ca89679c3f
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ComfyUI's state is mostly multi-GB checkpoints that users add and remove
by hand. With this new option it can be located anywhere, not just under /var/lib.

Assisted-by: Claude Code:claude-opus-5 (mostly)
Co-authored-by: ilyusha <121713022+rokokol@users.noreply.github.com>
---
 nixos/modules/services/misc/comfyui.nix | 43 +++++++++++++++++++++----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
index d48ed346e7ef..5f2c2fc24d46 100644
--- a/nixos/modules/services/misc/comfyui.nix
+++ b/nixos/modules/services/misc/comfyui.nix
@@ -6,6 +6,9 @@
 }:
 let
   cfg = config.services.comfyui;
+
+  # By default a StateDirectory is used; anything else needs its own directory and a hole in the unit's mount namespace.
+  isDefaultDataDir = cfg.dataDir == "/var/lib/comfyui";
 in
 {
   options = {
@@ -13,6 +16,20 @@ in
       enable = lib.mkEnableOption "ComfyUI";
       package = lib.mkPackageOption pkgs "comfyui" { };
 
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/comfyui";
+        example = "/srv/comfyui";
+        description = ''
+          Directory holding ComfyUI's state: models, custom nodes, inputs, outputs and the database.
+
+          Defaults to the unit's `StateDirectory`.
+          Any other directory is created with systemd-tmpfiles and bind-mounted into the service.
+
+          Existing state is not migrated, you need to move it yourself.
+        '';
+      };
+
       listen = lib.mkOption {
         type = with lib.types; listOf str;
         default = [
@@ -46,6 +63,8 @@ in
         ];
         description = ''
           Extra arguments to pass to the server. See `comfyui --help` for available args.
+
+          Flags set by the module are prepended with `lib.mkBefore`, so any user supplied flag wins over that.
         '';
       };
     };
@@ -53,12 +72,21 @@ in
 
   config = lib.mkIf cfg.enable {
     services.comfyui.extraArgs = lib.mkBefore [
-      "--base-directory=/var/lib/comfyui"
-      "--database-url=sqlite:////var/lib/comfyui/user/comfyui.db"
+      "--base-directory=${cfg.dataDir}"
+      "--database-url=sqlite:///${cfg.dataDir}/user/comfyui.db"
       "--listen=${lib.concatStringsSep "," cfg.listen}"
       "--port=${toString cfg.port}"
     ];
 
+    # owner read back from the unit, not spelled out: StateDirectory= infers it, this rule has to be told
+    systemd.tmpfiles.settings = lib.mkIf (!isDefaultDataDir) {
+      "10-comfyui".${cfg.dataDir}.d = {
+        user = config.systemd.services.comfyui.serviceConfig.User;
+        group = config.systemd.services.comfyui.serviceConfig.Group;
+        mode = "0700";
+      };
+    };
+
     systemd.services.comfyui = {
       description = "Powerful and modular diffusion model GUI, api and backend";
       wantedBy = [ "multi-user.target" ];
@@ -66,8 +94,8 @@ in
 
       preStart = ''
         for d in custom_nodes input output models; do
-          if [[ ! -d /var/lib/comfyui/$d ]]; then
-            cp --no-preserve=all -r ${cfg.package}/share/comfyui/$d /var/lib/comfyui/
+          if [[ ! -d "${cfg.dataDir}/$d" ]]; then
+            cp --no-preserve=all -r ${cfg.package}/share/comfyui/$d "${cfg.dataDir}/"
           fi
         done
       '';
@@ -77,10 +105,13 @@ in
         Group = "comfyui";
         Restart = "always";
         RestartSec = "5sec"; # don't crash loop immediately
-        StateDirectory = "comfyui";
+        StateDirectory = lib.mkIf isDefaultDataDir "comfyui";
         Type = "simple";
         User = "comfyui";
 
+        # This is a bind mount, not ReadWritePaths, so that with ProtectHome it is not shadowed by a tmpfs.
+        BindPaths = lib.mkIf (!isDefaultDataDir) [ cfg.dataDir ];
+
         # required for Torch and GPU acceleration
         BindReadOnlyPaths = [ "/proc/cpuinfo" ];
         PrivateDevices = false;
@@ -123,7 +154,7 @@ in
       groups.comfyui = { };
       users.comfyui = {
         group = "comfyui";
-        home = "/var/lib/comfyui";
+        home = cfg.dataDir;
         isSystemUser = true;
       };
     };
