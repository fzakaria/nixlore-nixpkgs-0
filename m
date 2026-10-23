From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lact: move the configuration options to a generic module
Date: Fri, 23 Oct 2026 14:13:17 +0000
Message-ID: <577887.patch.7bc9bf0d809f@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/7bc9bf0d809f423cabd36d94e55e971173df88b5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`settings` and the code that writes `config.yaml` from it do not depend on
NixOS. They move to a module in `modules/generic/pkgs/by-name/la/lact`, which
`pkgs.lact.configFiles` exposes through `pkgs.configFiles`. A system that does
not use NixOS builds the same file with
`(pkgs.lact.configFiles.eval { settings = ...; }).portable.directory`.
`pkgs.lact.configModule` exposes the module itself, to use it in a different
`pkgs.configFiles` call.

The NixOS module imports `config-files.nix` by path, and puts the module next
to the options that only NixOS has, so every option keeps its path. It gains
the `services.lact.portable.files` and `services.lact.portable.directory`
options. The import does not evaluate the package, and the documentation of
the options builds in the sandbox.

The system that NixOS builds does not change.

Assisted-by: Claude:claude-opus-5-5
---
 .../pkgs/by-name/la/lact/config-files.nix     |  6 ++
 .../pkgs/by-name/la/lact/config-module.nix    | 42 +++++++++++
 nixos/modules/services/hardware/lact.nix      | 71 +++++++++----------
 pkgs/by-name/la/lact/package.nix              | 10 +++
 4 files changed, 93 insertions(+), 36 deletions(-)
 create mode 100644 modules/generic/pkgs/by-name/la/lact/config-files.nix
 create mode 100644 modules/generic/pkgs/by-name/la/lact/config-module.nix

diff --git a/modules/generic/pkgs/by-name/la/lact/config-files.nix b/modules/generic/pkgs/by-name/la/lact/config-files.nix
new file mode 100644
index 000000000000..4eaf012d10f0
--- /dev/null
+++ b/modules/generic/pkgs/by-name/la/lact/config-files.nix
@@ -0,0 +1,6 @@
+# The inputs of `pkgs.configFiles`. `nixos/modules/services/hardware/lact.nix`
+# imports this file by path.
+{
+  name = "lact";
+  moduleFiles = [ ./config-module.nix ];
+}
diff --git a/modules/generic/pkgs/by-name/la/lact/config-module.nix b/modules/generic/pkgs/by-name/la/lact/config-module.nix
new file mode 100644
index 000000000000..aa58a71809b0
--- /dev/null
+++ b/modules/generic/pkgs/by-name/la/lact/config-module.nix
@@ -0,0 +1,42 @@
+# Configuration of LACT, as a module that maps the options to the files that
+# LACT reads. `pkgs.lact.configFiles` exposes it, so that a system that does not
+# use NixOS can also evaluate it. `pkgs.lact.configModule` exposes this file, to
+# use it in a different `pkgs.configFiles` call.
+# Non-module dependencies. `pkgs.configFiles` gives them.
+{ formats }:
+
+{
+  config,
+  lib,
+  ...
+}:
+let
+  format = formats.yaml { };
+in
+{
+  options.settings = lib.mkOption {
+    default = { };
+    type = lib.types.submodule {
+      freeformType = format.type;
+    };
+
+    description = ''
+      Settings for LACT.
+
+      The easiest method of acquiring the settings is to delete
+      {file}`/etc/lact/config.yaml`, enter your settings and look
+      at the file.
+
+      ::: {.note}
+      When `settings` is populated, the config file will be a symbolic link
+      and thus LACT daemon will not be able to modify it through the GUI.
+      :::
+    '';
+  };
+
+  config.portable.files."config.yaml" = {
+    enable = config.settings != { };
+    inherit format;
+    value = config.settings;
+  };
+}
diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index e797892b585f..451db8e7aed0 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -6,45 +6,41 @@
 }:
 let
   cfg = config.services.lact;
-  configFormat = pkgs.formats.yaml { };
-  configFile = configFormat.generate "lact-config.yaml" cfg.settings;
+  configFile = cfg.portable.files."config.yaml";
 in
 {
   meta.maintainers = [ lib.maintainers.johnrtitor ];
 
-  options.services.lact = {
-    enable = lib.mkEnableOption null // {
-      description = ''
-        Whether to enable LACT, a tool for monitoring, configuring and overclocking GPUs.
+  options.services.lact = lib.mkOption {
+    default = { };
+    description = ''
+      LACT, a tool for monitoring, configuring and overclocking GPUs.
+    '';
 
-        ::: {.note}
-        If you are on an AMD GPU, it is recommended to enable overdrive mode by using
-        `hardware.amdgpu.overdrive.enable = true;` in your configuration.
-        See [LACT wiki](https://github.com/ilya-zlobintsev/LACT/wiki/Overclocking-(AMD)) for more information.
-        :::
-      '';
-    };
-
-    package = lib.mkPackageOption pkgs "lact" { };
-
-    settings = lib.mkOption {
-      default = { };
-      type = lib.types.submodule {
-        freeformType = configFormat.type;
-      };
+    # The options that map the settings to the configuration file are next to
+    # the package, so that a system that does not use NixOS can use them too.
+    # The import by path does not evaluate the package, see `pkgs.configFiles`.
+    type = lib.types.submoduleWith {
+      modules = [
+        (pkgs.configFiles (import ../../../../modules/generic/pkgs/by-name/la/lact/config-files.nix)).module
+        {
+          options = {
+            enable = lib.mkEnableOption null // {
+              description = ''
+                Whether to enable LACT, a tool for monitoring, configuring and overclocking GPUs.
 
-      description = ''
-        Settings for LACT.
+                ::: {.note}
+                If you are on an AMD GPU, it is recommended to enable overdrive mode by using
+                `hardware.amdgpu.overdrive.enable = true;` in your configuration.
+                See [LACT wiki](https://github.com/ilya-zlobintsev/LACT/wiki/Overclocking-(AMD)) for more information.
+                :::
+              '';
+            };
 
-        The easiest method of acquiring the settings is to delete
-        {file}`/etc/lact/config.yaml`, enter your settings and look
-        at the file.
-
-        ::: {.note}
-        When `settings` is populated, the config file will be a symbolic link
-        and thus LACT daemon will not be able to modify it through the GUI.
-        :::
-      '';
+            package = lib.mkPackageOption pkgs "lact" { };
+          };
+        }
+      ];
     };
   };
 
@@ -52,16 +48,19 @@ in
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
 
-    environment.etc."lact/config.yaml" = lib.mkIf (cfg.settings != { }) {
-      source = configFile;
-    };
+    environment.etc = lib.mapAttrs' (
+      _name: file:
+      lib.nameValuePair "lact/${file.target}" {
+        inherit (file) enable source;
+      }
+    ) cfg.portable.files;
 
     systemd.services.lactd = {
       description = "LACT GPU Control Daemon";
       wantedBy = [ "multi-user.target" ];
 
       # Restart when the config file changes.
-      restartTriggers = lib.mkIf (cfg.settings != { }) [ configFile ];
+      restartTriggers = lib.mkIf configFile.enable [ configFile.source ];
     };
   };
 }
diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 984b724e8680..daa74fb91da8 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -22,8 +22,16 @@
   hwdata,
   fuse3,
   autoAddDriverRunpath,
+  configFiles,
+  path,
 }:
 
+let
+  # In `modules`, not in this directory, so that the sandbox that builds the
+  # option documentation contains it. See "Modules of a package" in the Nixpkgs
+  # manual.
+  genericModules = path + "/modules/generic/pkgs/by-name/la/lact";
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
   version = "0.10.1";
@@ -132,6 +140,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     }
   '';
 
+  passthru.configFiles = configFiles (import (genericModules + "/config-files.nix"));
+  passthru.configModule = genericModules + "/config-module.nix";
   passthru.updateScript = nix-update-script { };
   passthru.tests = {
     inherit (nixosTests) lact;
