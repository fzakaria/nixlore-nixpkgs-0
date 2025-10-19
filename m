From: "Aliaksandr" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-gc: cleanups
Date: Sun, 19 Oct 2025 23:01:25 +0000
Message-ID: <453642.patch.707549ddbcd4@nixpkgs.nixlore.dev>
In-Reply-To: <453642@nixpkgs.nixlore.dev>
References: <453642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453642/commits/707549ddbcd4f6446a5b6fd6074c39912cc29693
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* modernize module
* do not generate timer on systems without nix
---
 nixos/modules/services/misc/nix-gc.nix | 141 ++++++++++++-------------
 1 file changed, 69 insertions(+), 72 deletions(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index a2aad33b310d..6598712266c9 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -1,104 +1,101 @@
 { config, lib, ... }:
-
 let
   cfg = config.nix.gc;
+  inherit (lib)
+    mkEnableOption
+    mkRenamedOptionModule
+    mkOption
+    types
+    ;
 in
-
 {
+  imports = [
+    (mkRenamedOptionModule [ "nix" "gc" "automatic" ] [ "nix" "gc" "enable" ])
+  ];
 
-  ###### interface
-
-  options = {
-
-    nix.gc = {
-
-      automatic = lib.mkOption {
-        default = false;
-        type = lib.types.bool;
-        description = "Automatically run the garbage collector at a specific time.";
-      };
-
-      dates = lib.mkOption {
-        type = with lib.types; either singleLineStr (listOf str);
-        apply = lib.toList;
-        default = [ "03:15" ];
-        example = "weekly";
-        description = ''
-          How often or when garbage collection is performed. For most desktop and server systems
-          a sufficient garbage collection is once a week.
-
-          This value must be a calendar event in the format specified by
-          {manpage}`systemd.time(7)`.
-        '';
-      };
-
-      randomizedDelaySec = lib.mkOption {
-        default = "0";
-        type = lib.types.singleLineStr;
-        example = "45min";
-        description = ''
-          Add a randomized delay before each garbage collection.
-          The delay will be chosen between zero and this value.
-          This value must be a time span in the format specified by
-          {manpage}`systemd.time(7)`
-        '';
-      };
+  options.nix.gc = {
+    enable = mkEnableOption "" // {
+      description = "Whether to automatically run the garbage collector at a specific time.";
+    };
 
-      persistent = lib.mkOption {
-        default = true;
-        type = lib.types.bool;
-        example = false;
-        description = ''
-          Takes a boolean argument. If true, the time when the service
-          unit was last triggered is stored on disk. When the timer is
-          activated, the service unit is triggered immediately if it
-          would have been triggered at least once during the time when
-          the timer was inactive. Such triggering is nonetheless
-          subject to the delay imposed by RandomizedDelaySec=. This is
-          useful to catch up on missed runs of the service when the
-          system was powered down.
-        '';
-      };
+    dates = mkOption {
+      type = with types; either singleLineStr (listOf str);
+      apply = lib.toList;
+      default = [ "03:15" ];
+      example = "weekly";
+      description = ''
+        How often or when garbage collection is performed. For most desktop and server systems
+        a sufficient garbage collection is once a week.
+
+        This value must be a calendar event in the format specified by
+        {manpage}`systemd.time(7)`.
+      '';
+    };
 
-      options = lib.mkOption {
-        default = "";
-        example = "--max-freed $((64 * 1024**3))";
-        type = lib.types.singleLineStr;
-        description = ''
-          Options given to [`nix-collect-garbage`](https://nixos.org/manual/nix/stable/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
-        '';
-      };
+    randomizedDelaySec = mkOption {
+      default = "0";
+      type = types.singleLineStr;
+      example = "45min";
+      description = ''
+        Add a randomized delay before each garbage collection.
+        The delay will be chosen between zero and this value.
+        This value must be a time span in the format specified by
+        {manpage}`systemd.time(7)`
+      '';
+    };
 
+    persistent = mkOption {
+      default = true;
+      type = types.bool;
+      example = false;
+      description = ''
+        Takes a boolean argument. If true, the time when the service
+        unit was last triggered is stored on disk. When the timer is
+        activated, the service unit is triggered immediately if it
+        would have been triggered at least once during the time when
+        the timer was inactive. Such triggering is nonetheless
+        subject to the delay imposed by RandomizedDelaySec=. This is
+        useful to catch up on missed runs of the service when the
+        system was powered down.
+      '';
     };
 
+    options = mkOption {
+      default = "";
+      example = "--max-freed $((64 * 1024**3))";
+      type = types.singleLineStr;
+      description = ''
+        Options given to [`nix-collect-garbage`](https://nixos.org/manual/nix/stable/command-ref/nix-collect-garbage) when the garbage collector is run automatically.
+      '';
+    };
   };
 
-  ###### implementation
-
-  config = {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.automatic -> config.nix.enable;
-        message = "nix.gc.automatic requires nix.enable";
+        assertion = cfg.enable -> config.nix.enable;
+        message = "`nix.gc.enable` requires `nix.enable = true`";
       }
     ];
 
-    systemd.services.nix-gc = lib.mkIf config.nix.enable {
+    systemd.services.nix-gc = {
       description = "Nix Garbage Collector";
-      script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
+      # No point in this if the nix daemon (and thus the nix store) is outside
+      unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
+      serviceConfig.ExecStart = "${config.nix.package}/bin/nix-collect-garbage ${cfg.options}";
       serviceConfig.Type = "oneshot";
-      startAt = lib.optionals cfg.automatic cfg.dates;
+      startAt = cfg.dates;
       # do not start and delay when switching
       restartIfChanged = false;
     };
 
-    systemd.timers.nix-gc = lib.mkIf cfg.automatic {
+    systemd.timers.nix-gc = {
       timerConfig = {
         RandomizedDelaySec = cfg.randomizedDelaySec;
         Persistent = cfg.persistent;
       };
     };
-
   };
 
+  meta.maintainers = with lib.maintainers; [ qweered ];
 }
