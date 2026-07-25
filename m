From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/bird: Wrap config in mkMerge
Date: Sat, 25 Jul 2026 14:04:19 +0000
Message-ID: <545617.patch.8aefdb03bb07@nixpkgs.nixlore.dev>
In-Reply-To: <545617@nixpkgs.nixlore.dev>
References: <545617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545617/commits/8aefdb03bb07f968e893e79d254f97f72d77e892
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit *only* wraps the existing config part of the module in a
single-item mkMerge call, with reformatting applied.

There are no functional changes and this commit is redundant, but serves
as a help for reviewers to review this incrementally.

I recommend reviewing this with --color-moved and
--color-moved-ws=ignore-all-space.

The next commits will make more use of this.
---
 nixos/modules/services/networking/bird.nix | 93 +++++++++++-----------
 1 file changed, 48 insertions(+), 45 deletions(-)

diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index e14dd10dfed6..e12bf4cc74f3 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -9,6 +9,7 @@ let
   inherit (lib)
     mkEnableOption
     mkIf
+    mkMerge
     mkOption
     optionalString
     types
@@ -97,55 +98,57 @@ in
   ];
 
   ###### implementation
-  config = mkIf cfg.enable {
-    environment.systemPackages = (lib.optional cfg.installWrapper userWrapper) ++ [ cfg.package ];
+  config = mkIf cfg.enable (mkMerge [
+    {
+      environment.systemPackages = (lib.optional cfg.installWrapper userWrapper) ++ [ cfg.package ];
 
-    environment.etc."bird/bird.conf".source = pkgs.writeTextFile {
-      name = "bird";
-      text = cfg.config;
-      derivationArgs.nativeBuildInputs = lib.optional cfg.checkConfig cfg.package;
-      checkPhase = optionalString cfg.checkConfig ''
-        ln -s $out bird.conf
-        ${cfg.preCheckConfig}
-        bird -d -p -c bird.conf || { exit=$?; cat -n bird.conf; exit $exit; }
-      '';
-    };
+      environment.etc."bird/bird.conf".source = pkgs.writeTextFile {
+        name = "bird";
+        text = cfg.config;
+        derivationArgs.nativeBuildInputs = lib.optional cfg.checkConfig cfg.package;
+        checkPhase = optionalString cfg.checkConfig ''
+          ln -s $out bird.conf
+          ${cfg.preCheckConfig}
+          bird -d -p -c bird.conf || { exit=$?; cat -n bird.conf; exit $exit; }
+        '';
+      };
 
-    systemd.services.bird = {
-      description = "BIRD Internet Routing Daemon";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      reloadTriggers = lib.optional cfg.autoReload config.environment.etc."bird/bird.conf".source;
-      serviceConfig = {
-        Type = "forking";
-        Restart = "on-failure";
-        User = "bird";
-        Group = "bird";
-        ExecStart = "${lib.getExe' cfg.package "bird"} -c /etc/bird/bird.conf";
-        ExecReload = "${lib.getExe' cfg.package "birdc"} configure";
-        ExecStop = "${lib.getExe' cfg.package "birdc"} down";
-        RuntimeDirectory = "bird";
-        CapabilityBoundingSet = caps;
-        AmbientCapabilities = caps;
-        ProtectSystem = "full";
-        ProtectHome = "yes";
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        SystemCallFilter = "~@cpu-emulation @debug @keyring @module @mount @obsolete @raw-io";
-        MemoryDenyWriteExecute = "yes";
+      systemd.services.bird = {
+        description = "BIRD Internet Routing Daemon";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+        reloadTriggers = lib.optional cfg.autoReload config.environment.etc."bird/bird.conf".source;
+        serviceConfig = {
+          Type = "forking";
+          Restart = "on-failure";
+          User = "bird";
+          Group = "bird";
+          ExecStart = "${lib.getExe' cfg.package "bird"} -c /etc/bird/bird.conf";
+          ExecReload = "${lib.getExe' cfg.package "birdc"} configure";
+          ExecStop = "${lib.getExe' cfg.package "birdc"} down";
+          RuntimeDirectory = "bird";
+          CapabilityBoundingSet = caps;
+          AmbientCapabilities = caps;
+          ProtectSystem = "full";
+          ProtectHome = "yes";
+          ProtectKernelTunables = true;
+          ProtectControlGroups = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          SystemCallFilter = "~@cpu-emulation @debug @keyring @module @mount @obsolete @raw-io";
+          MemoryDenyWriteExecute = "yes";
+        };
       };
-    };
-    users = {
-      users.bird = {
-        description = "BIRD Internet Routing Daemon user";
-        group = "bird";
-        isSystemUser = true;
+      users = {
+        users.bird = {
+          description = "BIRD Internet Routing Daemon user";
+          group = "bird";
+          isSystemUser = true;
+        };
+        groups.bird = { };
       };
-      groups.bird = { };
-    };
-  };
+    }
+  ]);
 
   meta = {
     maintainers = with lib.maintainers; [ herbetom ];
