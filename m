From: "Vincent Zimmer" <vzimmer@ieee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/apparmor: make apparmor-utils optional
Date: Wed, 09 Dec 2026 22:21:00 +0000
Message-ID: <600054.patch.f0e950aba32b@nixpkgs.nixlore.dev>
In-Reply-To: <600054@nixpkgs.nixlore.dev>
References: <600054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600054/commits/f0e950aba32b30830e9751bbe084d310db351ead
X-GitHub-Login: vincent-j-zimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add security.apparmor.utils.enable (default true). When disabled,
apparmor-utils and the aa-logprof configuration in /etc/apparmor/ are
left out. Loading and reloading policies does not need them: ExecReload
now uses aa-remove-unknown from apparmor-init.

The test gets a second node with utils.enable = false, and both nodes
check that a reload removes a profile that is not in /etc/apparmor.d.
---
 nixos/modules/security/apparmor.nix | 97 +++++++++++++++++------------
 nixos/tests/apparmor/default.nix    | 45 ++++++++++---
 2 files changed, 93 insertions(+), 49 deletions(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index 7e33dd027e73..c42e7b2fed4f 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -103,6 +103,19 @@ in
         Beware that AppArmor policies almost always contain Nix store paths,
         and thus produce at each change of these paths
         a new cached version accumulating in the cache'';
+      utils.enable =
+        lib.mkEnableOption ''
+          the AppArmor profiling and management tools
+          (`aa-logprof`, `aa-genprof`, `aa-enforce`, ...) from `apparmor-utils`
+          and their configuration in `/etc/apparmor/`.
+
+          These are Python programs and pull in Python and the kernel headers.
+          Loading, reloading and removing the policies does not need them,
+          so this can be disabled on systems that are not used to write profiles''
+        // {
+          default = true;
+          example = false;
+        };
       killUnconfinedConfinables = lib.mkEnableOption ''
         killing of processes which have an AppArmor profile enabled
         (in [](#opt-security.apparmor.policies))
@@ -135,9 +148,9 @@ in
     );
 
     environment.systemPackages = [
-      pkgs.apparmor-utils
       pkgs.apparmor-bin-utils
-    ];
+    ]
+    ++ lib.optional cfg.utils.enable pkgs.apparmor-utils;
     environment.etc."apparmor.d".source = pkgs.linkFarm "apparmor.d" (
       # It's important to put only enabledPolicies here and not all cfg.policies
       # because aa-remove-unknown reads profiles from all /etc/apparmor.d/*
@@ -154,49 +167,53 @@ in
     ''
     + lib.concatMapStrings (p: "Include ${p}/etc/apparmor.d\n") cfg.packages;
     # For aa-logprof
-    environment.etc."apparmor/apparmor.conf".text = "";
+    environment.etc."apparmor/apparmor.conf" = lib.mkIf cfg.utils.enable { text = ""; };
     # For aa-logprof
-    environment.etc."apparmor/severity.db".source = pkgs.apparmor-utils + "/etc/apparmor/severity.db";
-    environment.etc."apparmor/logprof.conf".source =
-      pkgs.runCommand "logprof.conf"
-        {
-          header = ''
-            [settings]
-              # /etc/apparmor.d/ is read-only on NixOS
-              profiledir = /var/cache/apparmor/logprof
-              inactive_profiledir = /etc/apparmor.d/disable
-              # Use: journalctl -b --since today --grep audit: | aa-logprof
-              logfiles = /dev/stdin
+    environment.etc."apparmor/severity.db" = lib.mkIf cfg.utils.enable {
+      source = pkgs.apparmor-utils + "/etc/apparmor/severity.db";
+    };
+    environment.etc."apparmor/logprof.conf" = lib.mkIf cfg.utils.enable {
+      source =
+        pkgs.runCommand "logprof.conf"
+          {
+            header = ''
+              [settings]
+                # /etc/apparmor.d/ is read-only on NixOS
+                profiledir = /var/cache/apparmor/logprof
+                inactive_profiledir = /etc/apparmor.d/disable
+                # Use: journalctl -b --since today --grep audit: | aa-logprof
+                logfiles = /dev/stdin
 
-              parser = ${pkgs.apparmor-parser}/bin/apparmor_parser
-              ldd = ${lib.getExe' pkgs.stdenv.cc.libc "ldd"}
-              logger = ${pkgs.util-linux}/bin/logger
+                parser = ${pkgs.apparmor-parser}/bin/apparmor_parser
+                ldd = ${lib.getExe' pkgs.stdenv.cc.libc "ldd"}
+                logger = ${pkgs.util-linux}/bin/logger
 
-              # customize how file ownership permissions are presented
-              # 0 - off
-              # 1 - default of what ever mode the log reported
-              # 2 - force the new permissions to be user
-              # 3 - force all perms on the rule to be user
-              default_owner_prompt = 1
+                # customize how file ownership permissions are presented
+                # 0 - off
+                # 1 - default of what ever mode the log reported
+                # 2 - force the new permissions to be user
+                # 3 - force all perms on the rule to be user
+                default_owner_prompt = 1
 
-              custom_includes = /etc/apparmor.d ${
-                lib.concatMapStringsSep " " (p: "${p}/etc/apparmor.d") cfg.packages
-              }
+                custom_includes = /etc/apparmor.d ${
+                  lib.concatMapStringsSep " " (p: "${p}/etc/apparmor.d") cfg.packages
+                }
 
-            [qualifiers]
-              ${pkgs.runtimeShell} = icnu
-              ${pkgs.bashInteractive}/bin/sh = icnu
-              ${pkgs.bashInteractive}/bin/bash = icnu
-              ${config.users.defaultUserShell} = icnu
+              [qualifiers]
+                ${pkgs.runtimeShell} = icnu
+                ${pkgs.bashInteractive}/bin/sh = icnu
+                ${pkgs.bashInteractive}/bin/bash = icnu
+                ${config.users.defaultUserShell} = icnu
+            '';
+            footer = "${pkgs.apparmor-utils}/etc/apparmor/logprof.conf";
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          ''
+            printf "%s" "$header" > $out
+            sed '1,/\[qualifiers\]/d' $footer >> $out
           '';
-          footer = "${pkgs.apparmor-utils}/etc/apparmor/logprof.conf";
-          strictDeps = true;
-          __structuredAttrs = true;
-        }
-        ''
-          printf "%s" "$header" > $out
-          sed '1,/\[qualifiers\]/d' $footer >> $out
-        '';
+    };
 
     boot.kernelParams = [ "apparmor=1" ];
     security.lsm = [ "apparmor" ];
@@ -258,7 +275,7 @@ in
               # one of the names within the content of the profiles in enabledPolicies
               # (indirectly read from /etc/apparmor.d/*, without recursing into sub-directory).
               # Note that this does not remove profiles dynamically generated by libvirt.
-              [ "${pkgs.apparmor-utils}/bin/aa-remove-unknown" ]
+              [ (lib.getExe' pkgs.apparmor-init "aa-remove-unknown") ]
             ++
               # Optionally kill the processes which are unconfined but now have a profile loaded
               # (because AppArmor can only start to confine new processes).
diff --git a/nixos/tests/apparmor/default.nix b/nixos/tests/apparmor/default.nix
index be35cec0da38..eb8fb9369cb3 100644
--- a/nixos/tests/apparmor/default.nix
+++ b/nixos/tests/apparmor/default.nix
@@ -7,15 +7,7 @@ let
       include <abstractions/base>
     }
   '';
-in
-{
-  name = "apparmor";
-  meta.maintainers = with lib.maintainers; [
-    julm
-    grimmauld
-  ];
-
-  nodes.machine =
+  machineModule =
     {
       lib,
       ...
@@ -56,16 +48,51 @@ in
         '';
       };
     };
+in
+{
+  name = "apparmor";
+  meta.maintainers = with lib.maintainers; [
+    julm
+    grimmauld
+  ];
+
+  nodes.machine = machineModule;
+
+  # The same policies without apparmor-utils: loading, reloading and
+  # removing policies must still work.
+  nodes.noUtils = {
+    imports = [ machineModule ];
+    security.apparmor.utils.enable = false;
+  };
 
   testScript =
     let
       inherit (lib) getExe getExe';
     in
     ''
+      start_all()
       machine.wait_for_unit("multi-user.target")
+      noUtils.wait_for_unit("multi-user.target")
 
       with subtest("AppArmor profiles are loaded"):
           machine.succeed("systemctl status apparmor.service")
+          noUtils.succeed("systemctl status apparmor.service")
+
+      # ExecReload runs aa-remove-unknown, which unloads profiles that are
+      # not in /etc/apparmor.d.
+      with subtest("Reloading removes unknown profiles"):
+          for m in (machine, noUtils):
+              m.succeed("echo 'profile stale /nonexistent { }' | ${getExe' pkgs.apparmor-parser "apparmor_parser"} --add")
+              m.succeed("grep -q '^stale ' /sys/kernel/security/apparmor/profiles")
+              m.succeed("systemctl reload apparmor.service")
+              m.fail("grep -q '^stale ' /sys/kernel/security/apparmor/profiles")
+              m.succeed("grep -q '^hello ' /sys/kernel/security/apparmor/profiles")
+
+      with subtest("utils.enable = false leaves out apparmor-utils"):
+          machine.succeed("command -v aa-logprof")
+          noUtils.fail("command -v aa-logprof")
+          noUtils.fail("test -e /etc/apparmor/logprof.conf")
+          noUtils.succeed("command -v aa-status")
 
       # AppArmor securityfs
       with subtest("AppArmor securityfs is mounted"):
