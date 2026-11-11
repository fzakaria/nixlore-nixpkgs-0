From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/bootvine: init nixos module
Date: Wed, 11 Nov 2026 14:20:12 +0000
Message-ID: <586741.patch.8887fdd269e7@nixpkgs.nixlore.dev>
In-Reply-To: <586741@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741/commits/8887fdd269e717022f224f83fd60ad783ae13a44
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/system/bootvine.nix    | 134 ++++++++++++++++++
 pkgs/by-name/bo/bootvine/package.nix          |   1 +
 4 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/system/bootvine.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..6ec7edbc7ee0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -56,6 +56,8 @@
 
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
+- [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
+
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6054cb5673f..59001b0cfba1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1629,6 +1629,7 @@
   ./services/security/warpgate.nix
   ./services/security/yubikey-agent.nix
   ./services/system/automatic-timezoned.nix
+  ./services/system/bootvine.nix
   ./services/system/bpftune.nix
   ./services/system/cachix-agent/default.nix
   ./services/system/cachix-watch-store.nix
diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
new file mode 100644
index 000000000000..6e511a900b25
--- /dev/null
+++ b/nixos/modules/services/system/bootvine.nix
@@ -0,0 +1,134 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.bootvine;
+
+  bootvineExe = lib.getExe cfg.package;
+  settingsFormat = pkgs.formats.toml { };
+
+  configFile =
+    let
+      uncheckedConfigFile = settingsFormat.generate "bootvine-unchecked.toml" cfg.settings;
+      configChecker =
+        if cfg.package == pkgs.bootvine then
+          pkgs.buildPackages.bootvine # works in cross-compilation scenarios
+        else if pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform then
+          cfg.package # only works in non-cross-compilation scenarios
+        else
+          null;
+    in
+    if configChecker != null then
+      pkgs.runCommand "bootvine.toml" { } ''
+        ${lib.getExe configChecker} check ${uncheckedConfigFile}
+        cp ${uncheckedConfigFile} $out
+      ''
+    else
+      uncheckedConfigFile;
+
+  configArgs = lib.optionalString (cfg.settings != { }) "--config ${configFile}";
+
+  # Draws on its own virtual terminal and switches the console to it.
+  consoleServiceConfig = {
+    Type = "simple";
+    StandardInput = "tty";
+    StandardOutput = "tty";
+    StandardError = "journal";
+    TTYPath = "/dev/tty12";
+    TTYReset = true;
+    TTYVTDisallocate = false;
+  };
+
+  bootService = {
+    description = "Live dependency tree of boot jobs";
+    wantedBy = [ "sysinit.target" ];
+    before = [
+      "display-manager.service"
+      "shutdown.target"
+    ];
+    conflicts = [ "shutdown.target" ];
+    unitConfig = {
+      DefaultDependencies = false;
+      IgnoreOnIsolate = true;
+    };
+    serviceConfig = consoleServiceConfig // {
+      # bootvine starts in the initrd and keeps running in the real root.
+      # When leaving the initrd, systemd kills all remaining processes except
+      # those whose argv[0] starts with `@`. `ExecStart=@<path> <argv0> ...`
+      # is how systemd sets argv[0], so this runs bootvine as `@bootvine`.
+      ExecStart = "@${bootvineExe} @bootvine ${configArgs}";
+    };
+  };
+in
+{
+  options.services.bootvine = {
+    enable = lib.mkEnableOption ''
+      bootvine, a live dependency tree of systemd jobs on the boot console,
+      similar to nix-output-monitor for nix builds.
+      It starts in the initrd and survives the switch to the real root. It
+      hands the console back once the display manager switches to its
+      terminal or the default target is reached, and comes back for shutdown
+      until systemd hands over to systemd-shutdown
+    '';
+
+    package = lib.mkPackageOption pkgs "bootvine" { };
+
+    settings = lib.mkOption {
+      inherit (settingsFormat) type;
+      default = { };
+      example = {
+        colors.tree.running-marker = "light-yellow";
+        timing.keep-final-frame-for = "500ms";
+      };
+      description = ''
+        Configuration for bootvine. `bootvine defaults --format nix` prints
+        every key with its default. The build fails if `bootvine check`
+        rejects the result (disabled if cfg.package is non-default and
+        cross-compiling).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services = {
+      bootvine = bootService;
+
+      bootvine-shutdown = {
+        description = "Live dependency tree of shutdown jobs";
+        wantedBy = [ "shutdown.target" ];
+        after = [
+          "bootvine.service"
+          "display-manager.service"
+        ];
+        unitConfig.DefaultDependencies = false;
+        serviceConfig = consoleServiceConfig // {
+          ExecStart = "${bootvineExe} --shutdown ${configArgs}";
+        };
+      };
+    };
+
+    boot.initrd.systemd = {
+      storePaths = [ bootvineExe ] ++ lib.optional (cfg.settings != { }) configFile;
+
+      services = {
+        bootvine = bootService;
+
+        systemd-hibernate-resume = {
+          after = [ "systemd-vconsole-setup.service" ];
+          serviceConfig = {
+            ExecStartPre = "-${bootvineExe} open-resume-console";
+            ExecStopPost = "-${bootvineExe} close-resume-console";
+          };
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    tfc
+    wvhulle
+  ];
+}
diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index b29f6964f91d..47593897534a 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -50,5 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "bootvine";
     maintainers = with lib.maintainers; [ wvhulle ];
+    platforms = lib.platforms.linux;
   };
 })
