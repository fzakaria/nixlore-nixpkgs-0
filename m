From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: prefer `==`/`!=` over `length` when checking for emptiness
Date: Sun, 26 Oct 2025 11:13:03 +0000
Message-ID: <455793.patch.b8ef649e2dca@nixpkgs.nixlore.dev>
In-Reply-To: <455793@nixpkgs.nixlore.dev>
References: <455793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455793/commits/b8ef649e2dca5082deb4c5ee70cadb19d313afab
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/lib-function-locations.nix             |  2 +-
 lib/filesystem.nix                                     |  2 +-
 maintainers/scripts/haskell/maintained-broken-pkgs.nix |  4 +---
 nixos/modules/config/resolvconf.nix                    |  2 +-
 nixos/modules/config/swap.nix                          |  2 +-
 nixos/modules/programs/freetds.nix                     |  2 +-
 nixos/modules/programs/zsh/oh-my-zsh.nix               |  6 ++----
 nixos/modules/programs/zsh/zsh-syntax-highlighting.nix |  9 ++++-----
 nixos/modules/security/default.nix                     |  4 ++--
 nixos/modules/security/doas.nix                        |  8 ++++----
 nixos/modules/security/sudo-rs.nix                     |  4 ++--
 nixos/modules/security/sudo.nix                        |  4 ++--
 nixos/modules/services/audio/liquidsoap.nix            |  2 +-
 nixos/modules/services/backup/restic.nix               |  6 +++---
 nixos/modules/services/desktop-managers/gnome.nix      |  2 +-
 nixos/modules/services/desktops/system76-scheduler.nix |  2 +-
 nixos/modules/services/hardware/bluetooth.nix          |  2 +-
 nixos/modules/services/hardware/fwupd.nix              |  2 +-
 nixos/modules/services/hardware/kanata.nix             |  4 ++--
 .../hardware/nvidia-container-toolkit/cdi-generate.nix |  7 ++-----
 .../hardware/nvidia-container-toolkit/default.nix      |  2 +-
 nixos/modules/services/home-automation/homebridge.nix  |  2 +-
 .../services/monitoring/prometheus/alertmanager.nix    |  4 +---
 .../services/monitoring/prometheus/pushgateway.nix     |  4 +---
 .../modules/services/networking/keepalived/default.nix |  6 +++---
 nixos/modules/services/networking/mosquitto.nix        |  2 +-
 .../services/networking/nm-file-secret-agent.nix       |  2 +-
 nixos/modules/services/networking/nylon.nix            |  2 +-
 nixos/modules/services/networking/pihole-ftl.nix       |  6 +++---
 nixos/modules/services/networking/prosody.nix          |  2 +-
 nixos/modules/services/networking/ssh/sshd.nix         |  7 +++----
 nixos/modules/services/networking/stunnel.nix          |  3 +--
 nixos/modules/services/networking/suricata/default.nix |  2 +-
 nixos/modules/services/networking/tayga.nix            |  2 +-
 nixos/modules/services/networking/zapret.nix           | 10 +++++-----
 nixos/modules/services/web-apps/nextcloud.nix          |  2 +-
 nixos/modules/services/web-apps/peertube-runner.nix    |  2 +-
 nixos/modules/services/web-servers/h2o/default.nix     |  2 +-
 nixos/modules/system/activation/bootspec.nix           |  2 +-
 nixos/modules/system/boot/loader/grub/ipxe.nix         |  2 +-
 nixos/modules/system/boot/systemd/tmpfiles.nix         |  2 +-
 nixos/modules/system/boot/systemd/userdbd.nix          |  2 +-
 nixos/modules/tasks/filesystems.nix                    |  2 +-
 .../dotnet/build-dotnet-module/default.nix             |  2 +-
 pkgs/build-support/replace-vars/replace-vars-with.nix  |  3 +--
 .../rust/build-rust-crate/build-crate.nix              |  4 ++--
 pkgs/build-support/trivial-builders/default.nix        |  5 +----
 pkgs/by-name/an/ani-cli/package.nix                    |  2 +-
 pkgs/by-name/ll/llm/package.nix                        |  2 +-
 pkgs/by-name/mo/monkeysphere/package.nix               |  4 +---
 pkgs/by-name/pr/prettier/package.nix                   |  4 ++--
 pkgs/by-name/ra/raylib/package.nix                     |  2 +-
 pkgs/by-name/re/restinio/package.nix                   |  2 +-
 pkgs/by-name/ta/taskwarrior3/package.nix               |  2 +-
 pkgs/development/compilers/dotnet/combine-packages.nix |  2 +-
 .../mobile/androidenv/compose-android-packages.nix     |  5 ++---
 .../mobile/androidenv/deploy-androidpackages.nix       |  2 +-
 pkgs/development/python-modules/cython/0.nix           |  2 +-
 pkgs/development/python-modules/cython/default.nix     |  2 +-
 .../ruby-modules/bundled-common/functions.nix          |  2 +-
 .../skaware-packages/build-skaware-package.nix         |  2 +-
 pkgs/games/cataclysm-dda/wrapper.nix                   |  2 +-
 .../darwin/apple-source-releases/mkAppleDerivation.nix |  2 +-
 pkgs/stdenv/generic/check-meta.nix                     |  4 ++--
 pkgs/stdenv/generic/make-derivation.nix                |  2 +-
 pkgs/top-level/release-haskell.nix                     |  3 +--
 66 files changed, 94 insertions(+), 116 deletions(-)

diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index 64a320f3f0cc..a6dd81262f07 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -17,7 +17,7 @@ let
           location = builtins.unsafeGetAttrPos name set;
         }
       ]
-      ++ lib.optionals (builtins.length prefix == 0 && builtins.isAttrs set.${name}) (
+      ++ lib.optionals (prefix == [ ] && builtins.isAttrs set.${name}) (
         libDefPos (prefix ++ [ name ]) set.${name}
       )
     ) (builtins.attrNames set);
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 750d47f8de18..d77fee51d08d 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -189,7 +189,7 @@ in
           files = builtins.attrNames (builtins.readDir path);
           matches = builtins.filter (match: match != null) (map (builtins.match pattern) files);
         in
-        if builtins.length matches != 0 then
+        if matches != [ ] then
           { inherit path matches; }
         else if path == /. then
           null
diff --git a/maintainers/scripts/haskell/maintained-broken-pkgs.nix b/maintainers/scripts/haskell/maintained-broken-pkgs.nix
index b4ee9420ee88..1f0e5d801ae3 100644
--- a/maintainers/scripts/haskell/maintained-broken-pkgs.nix
+++ b/maintainers/scripts/haskell/maintained-broken-pkgs.nix
@@ -1,9 +1,7 @@
 let
   nixpkgs = import ../../..;
   inherit (nixpkgs { }) haskellPackages lib;
-  maintainedPkgs = lib.filterAttrs (
-    _: v: builtins.length (v.meta.maintainers or [ ]) > 0
-  ) haskellPackages;
+  maintainedPkgs = lib.filterAttrs (_: v: v.meta.maintainers or [ ] != [ ]) haskellPackages;
   brokenPkgs = lib.filterAttrs (_: v: v.meta.broken) maintainedPkgs;
   transitiveBrokenPkgs = lib.filterAttrs (
     _: v: !(builtins.tryEval (v.outPath or null)).success && !v.meta.broken
diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index e5831c0a71db..170cfe890116 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -26,7 +26,7 @@ let
     # regenerated.
     libc_restart='/run/current-system/systemd/bin/systemctl try-restart --no-block nscd.service 2> /dev/null'
   ''
-  + lib.optionalString (lib.length resolvconfOptions > 0) ''
+  + lib.optionalString (resolvconfOptions != [ ]) ''
     # Options as described in resolv.conf(5)
     resolv_conf_options='${lib.concatStringsSep " " resolvconfOptions}'
   ''
diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index bd4b9cd0475e..0125a7f20b43 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -238,7 +238,7 @@ in
 
   };
 
-  config = mkIf ((lib.length config.swapDevices) != 0) {
+  config = mkIf (config.swapDevices != [ ]) {
     assertions = lib.map (sw: {
       assertion =
         sw.randomEncryption.enable -> builtins.match "/dev/disk/by-(uuid|label)/.*" sw.device == null;
diff --git a/nixos/modules/programs/freetds.nix b/nixos/modules/programs/freetds.nix
index 9bcae0068919..a49a42d31af2 100644
--- a/nixos/modules/programs/freetds.nix
+++ b/nixos/modules/programs/freetds.nix
@@ -43,7 +43,7 @@ in
 
   ###### implementation
 
-  config = lib.mkIf (builtins.length (builtins.attrNames cfg) > 0) {
+  config = lib.mkIf (cfg != { }) {
 
     environment.variables.FREETDSCONF = "/etc/freetds.conf";
     environment.variables.FREETDS = "/etc/freetds.conf";
diff --git a/nixos/modules/programs/zsh/oh-my-zsh.nix b/nixos/modules/programs/zsh/oh-my-zsh.nix
index 77e5a5f18f02..bec1523547c2 100644
--- a/nixos/modules/programs/zsh/oh-my-zsh.nix
+++ b/nixos/modules/programs/zsh/oh-my-zsh.nix
@@ -28,7 +28,7 @@ let
   custom =
     if cfg.custom != null then
       cfg.custom
-    else if builtins.length cfg.customPkgs == 0 then
+    else if cfg.customPkgs == [ ] then
       null
     else
       pkgs.linkFarm "oh-my-zsh-custom" [
@@ -134,9 +134,7 @@ in
       # oh-my-zsh configuration generated by NixOS
       export ZSH=${cfg.package}/share/oh-my-zsh
 
-      ${lib.optionalString (
-        builtins.length (cfg.plugins) > 0
-      ) "plugins=(${builtins.concatStringsSep " " cfg.plugins})"}
+      ${lib.optionalString (cfg.plugins != [ ]) "plugins=(${builtins.concatStringsSep " " cfg.plugins})"}
 
       ${lib.optionalString (custom != null) "ZSH_CUSTOM=\"${custom}\""}
 
diff --git a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
index c9646d5cee06..36bd0fe07877 100644
--- a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
+++ b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
@@ -98,8 +98,7 @@ in
 
     assertions = [
       {
-        assertion =
-          builtins.length (builtins.attrNames cfg.patterns) > 0 -> builtins.elem "pattern" cfg.highlighters;
+        assertion = cfg.patterns != { } -> builtins.elem "pattern" cfg.highlighters;
         message = ''
           When highlighting patterns, "pattern" needs to be included in the list of highlighters.
         '';
@@ -112,14 +111,14 @@ in
           "source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
         ]
         ++ lib.optional (
-          builtins.length (cfg.highlighters) > 0
+          cfg.highlighters != [ ]
         ) "ZSH_HIGHLIGHT_HIGHLIGHTERS=(${builtins.concatStringsSep " " cfg.highlighters})"
-        ++ lib.optionals (builtins.length (builtins.attrNames cfg.patterns) > 0) (
+        ++ lib.optionals (cfg.patterns != { }) (
           lib.mapAttrsToList (
             pattern: design: "ZSH_HIGHLIGHT_PATTERNS+=('${pattern}' '${design}')"
           ) cfg.patterns
         )
-        ++ lib.optionals (builtins.length (builtins.attrNames cfg.styles) > 0) (
+        ++ lib.optionals (cfg.styles != { }) (
           lib.mapAttrsToList (styles: design: "ZSH_HIGHLIGHT_STYLES[${styles}]='${design}'") cfg.styles
         )
       )
diff --git a/nixos/modules/security/default.nix b/nixos/modules/security/default.nix
index 5170383d6f5e..2016214e8ff6 100644
--- a/nixos/modules/security/default.nix
+++ b/nixos/modules/security/default.nix
@@ -22,10 +22,10 @@ in
         "bpf"
       ];
     }
-    (lib.mkIf (lib.lists.length cfg.lsm > 0) {
+    (lib.mkIf (cfg.lsm != [ ]) {
       assertions = [
         {
-          assertion = builtins.length (lib.filter (lib.hasPrefix "security=") config.boot.kernelParams) == 0;
+          assertion = lib.filter (lib.hasPrefix "security=") config.boot.kernelParams == [ ];
           message = "security parameter in boot.kernelParams cannot be used when security.lsm is used";
         }
       ];
diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
index b470783126e7..829c7fd4d8bd 100644
--- a/nixos/modules/security/doas.nix
+++ b/nixos/modules/security/doas.nix
@@ -25,7 +25,7 @@ let
     rule:
     if (rule.args == null) then
       ""
-    else if (lib.length rule.args == 0) then
+    else if (rule.args == [ ]) then
       "args"
     else
       "args ${lib.concatStringsSep " " rule.args}";
@@ -41,11 +41,11 @@ let
 
       args = mkArgs rule;
     in
-    lib.optionals (lib.length cfg.extraRules > 0) [
-      (lib.optionalString (lib.length rule.users > 0) (
+    lib.optionals (cfg.extraRules != [ ]) [
+      (lib.optionalString (rule.users != [ ]) (
         map (usr: "permit ${opts} ${mkUsrString usr} ${as} ${cmd} ${args}") rule.users
       ))
-      (lib.optionalString (lib.length rule.groups > 0) (
+      (lib.optionalString (rule.groups != [ ]) (
         map (grp: "permit ${opts} ${mkGrpString grp} ${as} ${cmd} ${args}") rule.groups
       ))
     ];
diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 50e50e77b851..3ce254e32f80 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -12,7 +12,7 @@ let
   toGroupString = group: if (lib.isInt group) then "%#${toString group}" else "%${group}";
 
   toCommandOptionsString =
-    options: "${lib.concatStringsSep ":" options}${lib.optionalString (lib.length options != 0) ":"} ";
+    options: "${lib.concatStringsSep ":" options}${lib.optionalString (options != [ ]) ":"} ";
 
   toCommandsString =
     commands:
@@ -257,7 +257,7 @@ in
           # or ‘security.sudo-rs.extraRules’ instead.
         ''
         (lib.pipe cfg.extraRules [
-          (lib.filter (rule: lib.length rule.commands != 0))
+          (lib.filter (rule: rule.commands != [ ]))
           (map (rule: [
             (map (
               user: "${toUserString user}     ${rule.host}=(${rule.runAs})    ${toCommandsString rule.commands}"
diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 150dd963d106..4cacb5e3fb5c 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -12,7 +12,7 @@ let
   toGroupString = group: if (lib.isInt group) then "%#${toString group}" else "%${group}";
 
   toCommandOptionsString =
-    options: "${lib.concatStringsSep ":" options}${lib.optionalString (lib.length options != 0) ":"} ";
+    options: "${lib.concatStringsSep ":" options}${lib.optionalString (options != [ ]) ":"} ";
 
   toCommandsString =
     commands:
@@ -268,7 +268,7 @@ in
           # or ‘security.sudo.extraRules’ instead.
         ''
         (lib.pipe cfg.extraRules [
-          (lib.filter (rule: lib.length rule.commands != 0))
+          (lib.filter (rule: rule.commands != [ ]))
           (map (rule: [
             (map (
               user: "${toUserString user}     ${rule.host}=(${rule.runAs})    ${toCommandsString rule.commands}"
diff --git a/nixos/modules/services/audio/liquidsoap.nix b/nixos/modules/services/audio/liquidsoap.nix
index 5a070a9b2116..c4725807f2c2 100644
--- a/nixos/modules/services/audio/liquidsoap.nix
+++ b/nixos/modules/services/audio/liquidsoap.nix
@@ -60,7 +60,7 @@ in
   };
   ##### implementation
 
-  config = lib.mkIf (builtins.length streams != 0) {
+  config = lib.mkIf (streams != [ ]) {
 
     users.users.liquidsoap = {
       uid = config.ids.uids.liquidsoap;
diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 85bb1cd0bf41..851125ed1012 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -254,8 +254,8 @@ in
 
             runCheck = lib.mkOption {
               type = lib.types.bool;
-              default = builtins.length config.services.restic.backups.${name}.checkOpts > 0;
-              defaultText = lib.literalExpression ''builtins.length config.services.backups.${name}.checkOpts > 0'';
+              default = config.services.restic.backups.${name}.checkOpts != [ ];
+              defaultText = lib.literalExpression ''config.services.backups.${name}.checkOpts != [ ]'';
               description = "Whether to run the `check` command with the provided `checkOpts` options.";
               example = true;
             };
@@ -406,7 +406,7 @@ in
         fileBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != [ ]);
         commandBackup = backup.command != [ ];
         doBackup = fileBackup || commandBackup;
-        pruneCmd = lib.optionals (builtins.length backup.pruneOpts > 0) [
+        pruneCmd = lib.optionals (backup.pruneOpts != [ ]) [
           (resticCmd + " unlock")
           (resticCmd + " forget --prune " + (lib.concatStringsSep " " backup.pruneOpts))
         ];
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 91f4002e59d7..6f84c359ed29 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -62,7 +62,7 @@ let
     destination = "/share/gnome-background-properties/nixos.xml";
   };
 
-  flashbackEnabled = cfg.flashback.enableMetacity || lib.length cfg.flashback.customSessions > 0;
+  flashbackEnabled = cfg.flashback.enableMetacity || cfg.flashback.customSessions != [ ];
   flashbackWms =
     lib.optional cfg.flashback.enableMetacity {
       wmName = "metacity";
diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 379e4a78c9e3..12d3692ac763 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -136,7 +136,7 @@ let
       ++ (optional (a.nice != null) "nice=${toString a.nice}")
       ++ (optional (a.class != null) "sched=${prioToString a.class a.prio}")
       ++ (optional (a.ioClass != null) "io=${prioToString a.ioClass a.ioPrio}")
-      ++ (optional ((builtins.length a.matchers) != 0)
+      ++ (optional (a.matchers != [ ])
         "{\n${concatStringsSep "\n" (map (m: "  ${indent}${m}") a.matchers)}\n${indent}}"
       )
     );
diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index ca89737e35fd..a74655e2634e 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -30,7 +30,7 @@ let
     Policy.AutoEnable = cfg.powerOnBoot;
   };
 
-  hasDisabledPlugins = builtins.length cfg.disabledPlugins > 0;
+  hasDisabledPlugins = cfg.disabledPlugins != [ ];
 
 in
 {
diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 1c059bf39e64..3a5c312283aa 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -19,7 +19,7 @@ let
         {
           fwupd = cfg.daemonSettings;
         }
-        // lib.optionalAttrs (lib.length (lib.attrNames cfg.uefiCapsuleSettings) != 0) {
+        // lib.optionalAttrs (cfg.uefiCapsuleSettings != { }) {
           uefi_capsule = cfg.uefiCapsuleSettings;
         }
       );
diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
index 08829cdf0351..991ebaac2348 100644
--- a/nixos/modules/services/hardware/kanata.nix
+++ b/nixos/modules/services/hardware/kanata.nix
@@ -93,7 +93,7 @@ let
         (lib.concatStringsSep " ")
       ];
     in
-    lib.optionalString ((lib.length devices) > 0) "linux-dev (${devicesString})";
+    lib.optionalString (devices != [ ]) "linux-dev (${devicesString})";
 
   mkConfig =
     name: keyboard:
@@ -195,7 +195,7 @@ in
     warnings =
       let
         keyboardsWithEmptyDevices = lib.filterAttrs (name: keyboard: keyboard.devices == [ ]) cfg.keyboards;
-        existEmptyDevices = lib.length (lib.attrNames keyboardsWithEmptyDevices) > 0;
+        existEmptyDevices = keyboardsWithEmptyDevices != { };
         moreThanOneKeyboard = lib.length (lib.attrNames cfg.keyboards) > 1;
       in
       lib.optional (existEmptyDevices && moreThanOneKeyboard)
diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
index 33a47013bab4..41a997a1b280 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix
@@ -18,10 +18,7 @@ let
     "additionalMount \"${mount.hostPath}\" \"${mount.containerPath}\" '${builtins.toJSON mount.mountOptions}'";
   mountsToCommands =
     mounts:
-    if (builtins.length mounts) == 0 then
-      "cat"
-    else
-      (lib.strings.concatMapStringsSep " | \\\n" mountToCommand mounts);
+    if mounts == [ ] then "cat" else (lib.strings.concatMapStringsSep " | \\\n" mountToCommand mounts);
 in
 writeScriptBin "nvidia-cdi-generator" ''
   #! ${runtimeShell}
@@ -30,7 +27,7 @@ writeScriptBin "nvidia-cdi-generator" ''
     ${lib.getExe' nvidia-container-toolkit "nvidia-ctk"} cdi generate \
       --format json \
       ${
-        if (builtins.length csv-files) > 0 then
+        if csv-files != [ ] then
           lib.concatMapStringsSep "\n" (file: "--csv.file ${file} \\") csv-files
         else
           "\\"
diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index 35a32b9ddcdb..0bb3fcab2102 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -176,7 +176,7 @@
         }
         {
           assertion =
-            ((builtins.length config.hardware.nvidia-container-toolkit.csv-files) > 0)
+            (config.hardware.nvidia-container-toolkit.csv-files != [ ])
             -> config.hardware.nvidia-container-toolkit.discovery-mode == "csv";
           message = ''When CSV files are provided, `config.hardware.nvidia-container-toolkit.discovery-mode` has to be set to `csv`.'';
         }
diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
index 9f0d379c6514..595ac478573e 100644
--- a/nixos/modules/services/home-automation/homebridge.nix
+++ b/nixos/modules/services/home-automation/homebridge.nix
@@ -74,7 +74,7 @@ let
     let
       conflictingPlatforms = builtins.filter (p: p.platform == "config") platforms;
     in
-    if builtins.length conflictingPlatforms > 0 then
+    if conflictingPlatforms != [ ] then
       throw "The platforms list must not contain any platform with platform type 'config'.  Use the uiSettings attribute instead."
     else
       platforms;
diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index 078abf9a1ff9..e8196f391b26 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -207,9 +207,7 @@ in
         serviceConfig = {
           ExecStart =
             "${cfg.package}/bin/alertmanager"
-            + lib.optionalString (lib.length cmdlineArgs != 0) (
-              " \\\n  " + lib.concatStringsSep " \\\n  " cmdlineArgs
-            );
+            + lib.optionalString (cmdlineArgs != [ ]) (" \\\n  " + lib.concatStringsSep " \\\n  " cmdlineArgs);
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
 
           EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
diff --git a/nixos/modules/services/monitoring/prometheus/pushgateway.nix b/nixos/modules/services/monitoring/prometheus/pushgateway.nix
index c86a3f84c952..15a2a717ac6f 100644
--- a/nixos/modules/services/monitoring/prometheus/pushgateway.nix
+++ b/nixos/modules/services/monitoring/prometheus/pushgateway.nix
@@ -160,9 +160,7 @@ in
       serviceConfig = {
         ExecStart =
           "${cfg.package}/bin/pushgateway"
-          + lib.optionalString (lib.length cmdlineArgs != 0) (
-            " \\\n  " + lib.concatStringsSep " \\\n  " cmdlineArgs
-          );
+          + lib.optionalString (cmdlineArgs != [ ]) (" \\\n  " + lib.concatStringsSep " \\\n  " cmdlineArgs);
 
         CapabilityBoundingSet = [ "" ];
         DeviceAllow = [ "" ];
diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
index 61f9d0b5afd9..38c427c4de4a 100644
--- a/nixos/modules/services/networking/keepalived/default.nix
+++ b/nixos/modules/services/networking/keepalived/default.nix
@@ -66,7 +66,7 @@ let
         ${optionalString i.vmacXmitBase "vmac_xmit_base"}
 
         ${optionalString (i.unicastSrcIp != null) "unicast_src_ip ${i.unicastSrcIp}"}
-        ${optionalString (builtins.length i.unicastPeers > 0) ''
+        ${optionalString (i.unicastPeers != [ ]) ''
           unicast_peer {
             ${concatStringsSep "\n" i.unicastPeers}
           }
@@ -76,13 +76,13 @@ let
           ${concatMapStringsSep "\n" virtualIpLine i.virtualIps}
         }
 
-        ${optionalString (builtins.length i.trackScripts > 0) ''
+        ${optionalString (i.trackScripts != [ ]) ''
           track_script {
             ${concatStringsSep "\n" i.trackScripts}
           }
         ''}
 
-        ${optionalString (builtins.length i.trackInterfaces > 0) ''
+        ${optionalString (i.trackInterfaces != [ ]) ''
           track_interface {
             ${concatStringsSep "\n" i.trackInterfaces}
           }
diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 9ac643706d40..2bf72abb92fc 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -481,7 +481,7 @@ let
     assertKeysValid "${prefix}.settings" freeformBridgeKeys bridge.settings
     ++ [
       {
-        assertion = lib.length bridge.addresses > 0;
+        assertion = bridge.addresses != [ ];
         message = "Bridge ${prefix} needs remote broker addresses";
       }
     ];
diff --git a/nixos/modules/services/networking/nm-file-secret-agent.nix b/nixos/modules/services/networking/nm-file-secret-agent.nix
index 4a1a36244cca..ccc8a1033192 100644
--- a/nixos/modules/services/networking/nm-file-secret-agent.nix
+++ b/nixos/modules/services/networking/nm-file-secret-agent.nix
@@ -8,7 +8,7 @@ let
   cfg = config.networking.networkmanager;
   toml = pkgs.formats.toml { };
 
-  enabled = (lib.length cfg.ensureProfiles.secrets.entries) > 0;
+  enabled = cfg.ensureProfiles.secrets.entries != [ ];
 
   nmFileSecretAgentConfig = {
     entry = builtins.map (
diff --git a/nixos/modules/services/networking/nylon.nix b/nixos/modules/services/networking/nylon.nix
index e7e4e024f8a2..09821a808f18 100644
--- a/nixos/modules/services/networking/nylon.nix
+++ b/nixos/modules/services/networking/nylon.nix
@@ -160,7 +160,7 @@ in
 
   ###### implementation
 
-  config = lib.mkIf (lib.length enabledNylons > 0) {
+  config = lib.mkIf (enabledNylons != [ ]) {
 
     users.users.nylon = {
       group = "nylon";
diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 3840d6fefd12..aedc60210153 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -229,7 +229,7 @@ in
       }
 
       {
-        assertion = builtins.length cfg.lists == 0 || cfg.webserverEnabled;
+        assertion = cfg.lists == [ ] || cfg.webserverEnabled;
         message = ''
           The Pi-hole webserver must be enabled for lists set in services.pihole-ftl.lists to be automatically loaded on startup via the web API.
           services.pihole-ftl.settings.port must be defined, e.g. by enabling services.pihole-web.enable and defining services.pihole-web.port.
@@ -238,7 +238,7 @@ in
 
       {
         assertion =
-          builtins.length cfg.lists == 0
+          cfg.lists == [ ]
           || !(hasAttrByPath [ "webserver" "api" "cli_pw" ] cfg.settings)
           || cfg.settings.webserver.api.cli_pw == true;
         message = ''
@@ -361,7 +361,7 @@ in
 
       pihole-ftl-setup = {
         description = "Pi-hole FTL setup";
-        enable = builtins.length cfg.lists > 0;
+        enable = cfg.lists != [ ];
 
         # Wait for network so lists can be downloaded
         after = [ "network-online.target" ];
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 12879870fe39..d94dfd7d5873 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -920,7 +920,7 @@ in
         '';
         errors = [
           {
-            assertion = (builtins.length cfg.muc > 0) || !cfg.xmppComplianceSuite;
+            assertion = (cfg.muc != [ ]) || !cfg.xmppComplianceSuite;
             message = ''
               You need to setup at least a MUC domain to comply with
               XEP-0423.
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 1301c3648011..e6cc3b8fb934 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -152,8 +152,7 @@ let
         };
       usersWithKeys = lib.attrValues (
         lib.flip lib.filterAttrs config.users.users (
-          n: u:
-          lib.length u.openssh.authorizedKeys.keys != 0 || lib.length u.openssh.authorizedKeys.keyFiles != 0
+          n: u: u.openssh.authorizedKeys.keys != [ ] || u.openssh.authorizedKeys.keyFiles != [ ]
         )
       );
     in
@@ -168,7 +167,7 @@ let
           text = lib.concatStringsSep "\n" u.openssh.authorizedPrincipals;
         };
       usersWithPrincipals = lib.attrValues (
-        lib.flip lib.filterAttrs config.users.users (n: u: lib.length u.openssh.authorizedPrincipals != 0)
+        lib.flip lib.filterAttrs config.users.users (n: u: u.openssh.authorizedPrincipals != [ ])
       );
     in
     lib.listToAttrs (map mkAuthPrincipalsFile usersWithPrincipals);
@@ -903,7 +902,7 @@ in
           ) duplicates;
         in
         {
-          assertion = lib.length duplicates == 0;
+          assertion = duplicates == [ ];
           message = ''Duplicate sshd config key; does your capitalization match the option's? Duplicate keys: ${formattedDuplicates}'';
         }
       )
diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 9ce2451b4231..7e4dd21c1c08 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -173,8 +173,7 @@ in
 
     assertions = lib.concatLists [
       (lib.singleton {
-        assertion =
-          (lib.length (lib.attrValues cfg.servers) != 0) || ((lib.length (lib.attrValues cfg.clients)) != 0);
+        assertion = (cfg.servers != { }) || (cfg.clients != { });
         message = "stunnel: At least one server- or client-configuration has to be present.";
       })
 
diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
index 5473fc913ebc..df1e98364f04 100644
--- a/nixos/modules/services/networking/suricata/default.nix
+++ b/nixos/modules/services/networking/suricata/default.nix
@@ -170,7 +170,7 @@ in
     mkIf cfg.enable {
       assertions = [
         {
-          assertion = (builtins.length captureInterfaces) > 0;
+          assertion = captureInterfaces != [ ];
           message = ''
             At least one capture interface must be configured:
             - `services.suricata.settings.af-packet`
diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
index f7221bdaf8c7..2a8376ebbd89 100644
--- a/nixos/modules/services/networking/tayga.nix
+++ b/nixos/modules/services/networking/tayga.nix
@@ -24,7 +24,7 @@ let
 
     ${concatStringsSep "\n" (mapAttrsToList (ipv4: ipv6: "map " + ipv4 + " " + ipv6) cfg.mappings)}
 
-    ${optionalString ((builtins.length cfg.log) > 0) ''
+    ${optionalString (cfg.log != [ ]) ''
       log ${concatStringsSep " " cfg.log}
     ''}
 
diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 6d99be824ca3..f9d27504a0f2 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -8,11 +8,11 @@ let
   cfg = config.services.zapret;
 
   whitelist = lib.optionalString (
-    (builtins.length cfg.whitelist) != 0
+    cfg.whitelist != [ ]
   ) "--hostlist ${pkgs.writeText "zapret-whitelist" (lib.concatStringsSep "\n" cfg.whitelist)}";
 
   blacklist =
-    lib.optionalString ((builtins.length cfg.blacklist) != 0)
+    lib.optionalString (cfg.blacklist != [ ])
       "--hostlist-exclude ${pkgs.writeText "zapret-blacklist" (lib.concatStringsSep "\n" cfg.blacklist)}";
 
   params = lib.concatStringsSep " " cfg.params;
@@ -134,15 +134,15 @@ in
       {
         assertions = [
           {
-            assertion = (builtins.length cfg.whitelist) == 0 || (builtins.length cfg.blacklist) == 0;
+            assertion = cfg.whitelist == [ ] || cfg.blacklist == [ ];
             message = "Can't specify both whitelist and blacklist.";
           }
           {
-            assertion = (builtins.length cfg.params) != 0;
+            assertion = cfg.params != [ ];
             message = "You have to specify zapret parameters. See the params option's description.";
           }
           {
-            assertion = cfg.udpSupport -> (builtins.length cfg.udpPorts) != 0;
+            assertion = cfg.udpSupport -> cfg.udpPorts != [ ];
             message = "You have to specify UDP ports or disable UDP support.";
           }
           {
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 76cb7471f6b9..6cb81db19f7e 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -122,7 +122,7 @@ let
     ) "s3_sse_c_key:${cfg.config.objectstore.s3.sseCKeyFile}")
     ++ (lib.optional (cfg.secretFile != null) "secret_file:${cfg.secretFile}");
 
-  requiresRuntimeSystemdCredentials = (lib.length runtimeSystemdCredentials) != 0;
+  requiresRuntimeSystemdCredentials = runtimeSystemdCredentials != [ ];
 
   occ = pkgs.writeShellApplication {
     name = "nextcloud-occ";
diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
index 0aae8e558825..52b3eb3f5eff 100644
--- a/nixos/modules/services/web-apps/peertube-runner.nix
+++ b/nixos/modules/services/web-apps/peertube-runner.nix
@@ -166,7 +166,7 @@ in
         config_file=$config_dir/config.toml
         cp -f --no-preserve=mode,ownership ${configFile} $config_file
 
-        ${lib.optionalString ((lib.length (lib.attrNames cfg.instancesToRegister)) > 0) ''
+        ${lib.optionalString (cfg.instancesToRegister != { }) ''
           # Temp config directory for registration commands
           temp_dir=$(mktemp --directory)
           temp_config_dir=$temp_dir/peertube-runner-nodejs/default
diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 719f6401103e..00e1ff088efd 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -394,7 +394,7 @@ in
             # TLS identity property
             || (
               builtins.hasAttr "identity" host
-              && builtins.length host.identity > 0
+              && host.identity != [ ]
               && builtins.all hasKeyPlusCert host.listen.ssl.identity
             )
             # TLS short-hand (was manually specified)
diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index c625b91ec1e2..8eb734ec5a80 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -14,7 +14,7 @@ let
   children = lib.mapAttrs (
     childName: childConfig: childConfig.configuration.system.build.toplevel
   ) config.specialisation;
-  hasAtLeastOneInitrdSecret = lib.length (lib.attrNames config.boot.initrd.secrets) > 0;
+  hasAtLeastOneInitrdSecret = config.boot.initrd.secrets != { };
   schemas = {
     v1 = rec {
       filename = "boot.json";
diff --git a/nixos/modules/system/boot/loader/grub/ipxe.nix b/nixos/modules/system/boot/loader/grub/ipxe.nix
index 9bd20ed38fee..09c3bf1bbd39 100644
--- a/nixos/modules/system/boot/loader/grub/ipxe.nix
+++ b/nixos/modules/system/boot/loader/grub/ipxe.nix
@@ -47,7 +47,7 @@ in
     };
   };
 
-  config = mkIf (builtins.length scripts != 0) {
+  config = mkIf (scripts != [ ]) {
 
     boot.loader.grub.extraEntries = toString (map grubEntry scripts);
 
diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 12eca48f945d..66bb6dfeb6f6 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -199,7 +199,7 @@ in
           map (path: path.target) config.boot.initrd.systemd.storePaths
         );
       in
-      lib.optional (lib.length paths > 0) (
+      lib.optional (paths != [ ]) (
         lib.concatStringsSep " " [
           "Files inside /etc/tmpfiles.d in the initrd need to be created with"
           "boot.initrd.systemd.tmpfiles.settings."
diff --git a/nixos/modules/system/boot/systemd/userdbd.nix b/nixos/modules/system/boot/systemd/userdbd.nix
index 8f88f0960433..f0e29217b74f 100644
--- a/nixos/modules/system/boot/systemd/userdbd.nix
+++ b/nixos/modules/system/boot/systemd/userdbd.nix
@@ -36,7 +36,7 @@ in
       message = "OpenSSH userdb integration requires security wrappers.";
     };
 
-    warnings = lib.optional (lib.length highSystemUsers > 0 && !cfg.silenceHighSystemUsers) ''
+    warnings = lib.optional (highSystemUsers != [ ] && !cfg.silenceHighSystemUsers) ''
       The following system users have UIDs higher than 1000:
 
       ${lib.concatLines (lib.map (user: user.name) highSystemUsers)}
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 74b3b83f09f7..de9668f16fb6 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -239,7 +239,7 @@ let
           (mkIf (utils.fsNeededForBoot config) [ "x-initrd.mount" ])
           (mkIf
             # With scripted stage 1, depends is implemented by sorting 'config.system.build.fileSystems'
-            (lib.length config.depends > 0 && (inInitrd -> moduleArgs.config.boot.initrd.systemd.enable))
+            (config.depends != [ ] && (inInitrd -> moduleArgs.config.boot.initrd.systemd.enable))
             (map (x: "x-systemd.requires-mounts-for=${optionalString inInitrd "/sysroot"}${x}") config.depends)
           )
         ];
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 393aa155eec5..909708deaf22 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -156,7 +156,7 @@ let
               (lib.filter (x: (lib.toIntBase10 x) < 65535)) # one version component in dotnet has to fit in 16 bits
             ];
           in
-          if (lib.length components) == 0 then
+          if components == [ ] then
             null
           else
             lib.concatStringsSep "." (
diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index c863c6fb617f..6fc34580f62f 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -103,8 +103,7 @@ let
     # Look for Nix identifiers surrounded by `@` that aren't substituted.
     checkPhase =
       let
-        lookahead =
-          if builtins.length left-overs == 0 then "" else "(?!${builtins.concatStringsSep "|" left-overs}@)";
+        lookahead = if left-overs == [ ] then "" else "(?!${builtins.concatStringsSep "|" left-overs}@)";
         regex = lib.escapeShellArg "@${lookahead}[a-zA-Z_][0-9A-Za-z_'-]*@";
       in
       ''
diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 24d51ce11382..b9a03a453a0c 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -88,7 +88,7 @@ in
 
 
 
-  ${lib.optionalString (lib.length crateBin > 0) (
+  ${lib.optionalString (crateBin != [ ]) (
     lib.concatMapStringsSep "\n" (
       bin:
       let
@@ -145,7 +145,7 @@ in
 
   # If crateBin is empty and hasCrateBin is not set then we must try to
   # detect some kind of bin target based on some files that might exist.
-  ${lib.optionalString (lib.length crateBin == 0 && !hasCrateBin) ''
+  ${lib.optionalString (crateBin == [ ] && !hasCrateBin) ''
     if [[ -e src/main.rs ]]; then
       mkdir -p target/bin
       ${build_bin} ${crateName} src/main.rs
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 620efd0cfad2..d20a388281b7 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -85,10 +85,7 @@ rec {
           let
             args = builtins.attrNames derivationArgs;
           in
-          if builtins.length args > 0 then
-            builtins.unsafeGetAttrPos (builtins.head args) derivationArgs
-          else
-            null;
+          if args != [ ] then builtins.unsafeGetAttrPos (builtins.head args) derivationArgs else null;
       }
       // (lib.optionalAttrs runLocal {
         preferLocalBuild = true;
diff --git a/pkgs/by-name/an/ani-cli/package.nix b/pkgs/by-name/an/ani-cli/package.nix
index b399dd8a704d..7cf4b970281a 100644
--- a/pkgs/by-name/an/ani-cli/package.nix
+++ b/pkgs/by-name/an/ani-cli/package.nix
@@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     wrapProgram $out/bin/ani-cli \
       --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs} \
-      ${lib.optionalString (builtins.length players > 0) "--suffix PATH : ${lib.makeBinPath players}"}
+      ${lib.optionalString (players != [ ]) "--suffix PATH : ${lib.makeBinPath players}"}
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index f2bb127d32aa..388bf2b3641d 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -41,6 +41,6 @@ let
   '';
 in
 
-assert lib.assertMsg (lib.length unknownNames == 0) unknownNamesDiagnostic;
+assert lib.assertMsg (unknownNames == [ ]) unknownNamesDiagnostic;
 
 llm.withPlugins pluginArgs
diff --git a/pkgs/by-name/mo/monkeysphere/package.nix b/pkgs/by-name/mo/monkeysphere/package.nix
index affe82b4671e..6ae771b05792 100644
--- a/pkgs/by-name/mo/monkeysphere/package.nix
+++ b/pkgs/by-name/mo/monkeysphere/package.nix
@@ -103,9 +103,7 @@ stdenv.mkDerivation rec {
             CryptOpenSSLBignum
           ]
         )
-        + lib.optionalString (
-          builtins.length runtimeDeps > 0
-        ) " --prefix PATH : ${lib.makeBinPath runtimeDeps}";
+        + lib.optionalString (runtimeDeps != [ ]) " --prefix PATH : ${lib.makeBinPath runtimeDeps}";
       wrapMonkeysphere =
         runtimeDeps: program: "wrapProgram $out/bin/${program} ${wrapperArgs runtimeDeps}\n";
       wrapPrograms = runtimeDeps: programs: lib.concatMapStrings (wrapMonkeysphere runtimeDeps) programs;
diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index c9886eb4fff8..3c7b417df2f7 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -66,7 +66,7 @@ let
 
       recAttrByPath =
         addresses: default: attrs:
-        if builtins.length addresses == 0 then
+        if addresses == [ ] then
           default
         else
           let
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper "${lib.getExe nodejs}" "$out/bin/prettier" \
       --add-flags "$out/lib/node_modules/prettier/bin/prettier.cjs"
   ''
-  + lib.optionalString (builtins.length plugins > 0) ''
+  + lib.optionalString (plugins != [ ]) ''
     wrapProgram $out/bin/prettier --add-flags "${
       builtins.concatStringsSep " " (lib.map (plugin: "--plugin=${nodeEntryPointOf plugin}") plugins)
     }";
diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
index a21c8674ab76..ccc7179ca75a 100644
--- a/pkgs/by-name/ra/raylib/package.nix
+++ b/pkgs/by-name/ra/raylib/package.nix
@@ -50,7 +50,7 @@ lib.checkListOfEnum "${pname}: platform"
       nativeBuildInputs = [
         cmake
       ]
-      ++ optional (builtins.length finalAttrs.appendRunpaths > 0) autoPatchelfHook;
+      ++ optional (finalAttrs.appendRunpaths != [ ]) autoPatchelfHook;
 
       buildInputs = optional (platform == "Desktop") glfw ++ optional (platform == "SDL") SDL2;
 
diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index cff1d36155c4..e5392e442944 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
         ];
       excludeRegex = "^(${builtins.concatStringsSep "|" disabledTests})";
     in
-    lib.optionalString (builtins.length disabledTests != 0) ''
+    lib.optionalString (disabledTests != [ ]) ''
       checkFlagsArray+=(ARGS="--exclude-regex '${excludeRegex}'")
     '';
 
diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 9a1c94241827..573f137f180d 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     patchShebangs test
   ''
-  + lib.optionalString (builtins.length finalAttrs.failingTests > 0) ''
+  + lib.optionalString (finalAttrs.failingTests != [ ]) ''
     substituteInPlace test/CMakeLists.txt \
       ${lib.concatMapStringsSep "\\\n  " (t: "--replace-fail ${t} '' ") finalAttrs.failingTests}
   '';
diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 1b08615b56e8..40406f14b296 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -15,7 +15,7 @@ let
   cli = builtins.head dotnetPackages;
   mkWrapper = callPackage ./wrapper.nix { };
 in
-assert lib.assertMsg ((builtins.length dotnetPackages) > 0) ''
+assert lib.assertMsg (dotnetPackages != [ ]) ''
   You must include at least one package, e.g
         `with dotnetCorePackages; combinePackages [
             sdk_9_0 aspnetcore_8_0
diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 6222b629f8df..ab0bb66447f1 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -185,7 +185,7 @@ let
           ) value;
           packageInfo = lib.attrByPath (lib.sublist 0 (builtins.length path - 1) path) null attrSet;
         in
-        lib.optionals (builtins.length validArchives > 0) (
+        lib.optionals (validArchives != [ ]) (
           lib.last (
             map (
               archive:
@@ -303,8 +303,7 @@ let
       false
     else if check == "if-supported" then
       let
-        hasSrc =
-          package: package.src != null && (builtins.isList package.src -> builtins.length package.src > 0);
+        hasSrc = package: package.src != null && (builtins.isList package.src -> package.src != [ ]);
       in
       packages != [ ] && lib.all hasSrc packages
     else
diff --git a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
index 21d30bc45e84..e243c3facd00 100644
--- a/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
+++ b/pkgs/development/mobile/androidenv/deploy-androidpackages.nix
@@ -44,7 +44,7 @@ let
       tag = builtins.head (builtins.match "([^:]+).*" name);
       hasXmlAttrs = builtins.hasAttr "element-attributes" doc;
       xmlValues = removeAttrs doc [ "element-attributes" ];
-      hasXmlValues = builtins.length (builtins.attrNames xmlValues) > 0;
+      hasXmlValues = xmlValues != { };
     in
     if hasXmlAttrs && hasXmlValues then
       "<${tag}${mkXmlAttrs doc.element-attributes}>${mkXmlValues xmlValues}</${tag}>"
diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
index f30b0b4f7452..dc1c6c0b0145 100644
--- a/pkgs/development/python-modules/cython/0.nix
+++ b/pkgs/development/python-modules/cython/0.nix
@@ -84,7 +84,7 @@ buildPythonPackage rec {
     ${python.interpreter} runtests.py -j$NIX_BUILD_CORES \
       --no-code-style \
       ${lib.optionalString (
-        builtins.length excludedTests != 0
+        excludedTests != [ ]
       ) ''--exclude="(${builtins.concatStringsSep "|" excludedTests})"''}
   '';
 
diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index c7ccfa5295cc..aafee8ac9cd8 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -71,7 +71,7 @@ buildPythonPackage rec {
           "-j$NIX_BUILD_CORES"
           "--no-code-style"
         ]
-        ++ lib.optionals (builtins.length excludedTests != 0) [
+        ++ lib.optionals (excludedTests != { }) [
           ''--exclude="(${builtins.concatStringsSep "|" excludedTests})"''
         ]
       );
diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
index 8b0d38d5388e..c87eafc1af18 100644
--- a/pkgs/development/ruby-modules/bundled-common/functions.nix
+++ b/pkgs/development/ruby-modules/bundled-common/functions.nix
@@ -67,7 +67,7 @@ rec {
     attrs:
     (
       !(attrs ? platforms)
-      || builtins.length attrs.platforms == 0
+      || attrs.platforms == [ ]
       || builtins.any (
         platform:
         platform.engine == rubyEngine && (!(platform ? version) || platform.version == version.majMin)
diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 063a1d9461b2..b78afbceb3a5 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
           "If you pass `manpages` to `skawarePackages.buildPackage`, you cannot have a `man` output already!"
       );
       # insert as early as possible, but keep the first element
-      if lib.length outputs > 0 then
+      if outputs != [ ] then
         [
           (lib.head outputs)
           "man"
diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
index 58d09b132686..3ee2e52c4f8f 100644
--- a/pkgs/games/cataclysm-dda/wrapper.nix
+++ b/pkgs/games/cataclysm-dda/wrapper.nix
@@ -12,7 +12,7 @@ let
   mods = if lib.isFunction pkgsSpec then pkgsSpec unwrapped.pkgs else pkgsSpec;
 in
 
-if builtins.length mods == 0 then
+if mods == [ ] then
   unwrapped
 else
   symlinkJoin {
diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
index 9feabef5265d..fb38670e3e54 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
@@ -27,7 +27,7 @@ lib.extendMkDerivation {
     in
     # You have to have at least `meson.build.in` when using xcodeHash to trigger the Meson
     # build support in `mkAppleDerivation`.
-    assert args ? xcodeHash -> lib.length mesonFiles > 0;
+    assert args ? xcodeHash -> mesonFiles != [ ];
     {
       pname = args.pname or releaseName;
       inherit (info) version;
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c59e92e114ea..6972072705b4 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -78,7 +78,7 @@ let
   hasListedLicense =
     assert areLicenseListsValid;
     list: attrs:
-    length list > 0
+    list != [ ]
     && hasLicense attrs
     && (
       if isList attrs.meta.license then
@@ -477,7 +477,7 @@ let
       actualOutputs = attrs.outputs or [ "out" ];
       missingOutputs = builtins.filter (output: !builtins.elem output actualOutputs) expectedOutputs;
     in
-    if config.checkMeta then builtins.length missingOutputs > 0 else false;
+    if config.checkMeta then missingOutputs != [ ] else false;
 
   # Check if a derivation is valid, that is whether it passes checks for
   # e.g brokenness or license.
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index d00df6ff4139..184221f7276d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -461,7 +461,7 @@ let
             }${name} for ${attrs.name or attrs.pname}"
         ) deps;
     in
-    if builtins.length erroneousHardeningFlags != 0 then
+    if erroneousHardeningFlags != [ ] then
       abort (
         "mkDerivation was called with unsupported hardening flags: "
         + lib.generators.toPretty { } {
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 5013bf119de8..9144232902a2 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -183,8 +183,7 @@ let
 
   # names of packages in an attribute set that are maintained
   maintainedPkgNames =
-    set:
-    builtins.attrNames (lib.filterAttrs (_: v: builtins.length (v.meta.maintainers or [ ]) > 0) set);
+    set: builtins.attrNames (lib.filterAttrs (_: v: v.meta.maintainers or [ ] != [ ]) set);
 
   recursiveUpdateMany = builtins.foldl' lib.recursiveUpdate { };
 
