From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/top-level: Install 'bootStage2' as 'init' in all non-initrd configs
Date: Wed, 10 Sep 2025 13:46:43 +0000
Message-ID: <441777.patch.6b5020dc9c16@nixpkgs.nixlore.dev>
In-Reply-To: <441777@nixpkgs.nixlore.dev>
References: <441777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441777/commits/6b5020dc9c163c0f9e23fd54f57d621b6aa14634
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eventually we'd like to change our posture on this, and somehow ensure
that 'init' is always our systemd binary, but for now containers
require us to do it this way.
---
 nixos/doc/manual/release-notes/rl-2511.section.md |  2 ++
 nixos/modules/system/activation/top-level.nix     |  2 +-
 nixos/modules/virtualisation/lxc-container.nix    | 12 +++++-------
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 5f6f123ac4e4..8f8fa42f8df0 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -148,6 +148,8 @@
 - The zookeeper project changed their logging tool to logback, therefore `services.zookeeper.logging` option has been updated to expect a logback compatible string.
 - The `dovecot` systemd service was renamed from `dovecot2` to `dovecot`. The former is now just an alias. Update any overrides on the systemd unit to the new name.
 
+- Configurations with `boot.initrd.systend.enable && !boot.initrd.enable` will have their `init` script at `$toplevel/init` instead of `$toplevel/prepare-root`. This is because it does not make sense for systemd stage 1 to affect the `init` script when stage 1 is entirely disabled (e.g. containers).
+
 - `Prosody` has been updated to major release 13 which removed some obsoleted modules and brought a couple of major and breaking changes:
   - The `http_files` module is now disabled by default because it now requires `http_files_dir` to be configured.
   - The `vcard_muc` module has been removed and got replaced by the inbuilt `muc_vcard` module.
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index b8662e992965..875e2d5410b3 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -12,7 +12,7 @@ let
     mkdir $out
 
     ${
-      if config.boot.initrd.systemd.enable then
+      if config.boot.initrd.enable && config.boot.initrd.systemd.enable then
         ''
           cp ${config.system.build.bootStage2} $out/prepare-root
           substituteInPlace $out/prepare-root --subst-var-by systemConfig $out
diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
index 8bd252e96c28..a6964b8b2c9a 100644
--- a/nixos/modules/virtualisation/lxc-container.nix
+++ b/nixos/modules/virtualisation/lxc-container.nix
@@ -28,9 +28,7 @@
   options = { };
 
   config =
-    let
-      initScript = if config.boot.initrd.systemd.enable then "prepare-root" else "init";
-    in
+
     {
       boot.isContainer = true;
       boot.postBootCommands = ''
@@ -79,7 +77,7 @@
 
         contents = [
           {
-            source = config.system.build.toplevel + "/${initScript}";
+            source = config.system.build.toplevel + "/init";
             target = "/sbin/init";
           }
           # Technically this is not required for lxc, but having also make this configuration work with systemd-nspawn.
@@ -104,7 +102,7 @@
 
         pseudoFiles = [
           "/sbin d 0755 0 0"
-          "/sbin/init s 0555 0 0 ${config.system.build.toplevel}/${initScript}"
+          "/sbin/init s 0555 0 0 ${config.system.build.toplevel}/init"
           "/dev d 0755 0 0"
           "/proc d 0555 0 0"
           "/sys d 0555 0 0"
@@ -113,7 +111,7 @@
 
       system.build.installBootLoader = pkgs.writeScript "install-lxc-sbin-init.sh" ''
         #!${pkgs.runtimeShell}
-        ${pkgs.coreutils}/bin/ln -fs "$1/${initScript}" /sbin/init
+        ${pkgs.coreutils}/bin/ln -fs "$1/init" /sbin/init
       '';
 
       # networkd depends on this, but systemd module disables this for containers
@@ -122,7 +120,7 @@
       systemd.packages = [ pkgs.distrobuilder.generator ];
 
       system.activationScripts.installInitScript = lib.mkForce ''
-        ln -fs $systemConfig/${initScript} /sbin/init
+        ln -fs $systemConfig/init /sbin/init
       '';
     };
 }
