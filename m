From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/throne: rename from nekoray
Date: Mon, 04 Aug 2025 14:33:32 +0000
Message-ID: <430949.patch.12085a24e819@nixpkgs.nixlore.dev>
In-Reply-To: <430949@nixpkgs.nixlore.dev>
References: <430949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430949/commits/12085a24e819e10e45c606e1200982333399445d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  2 +-
 nixos/modules/programs/nekoray.nix | 90 ----------------------------
 nixos/modules/programs/throne.nix  | 95 ++++++++++++++++++++++++++++++
 3 files changed, 96 insertions(+), 91 deletions(-)
 delete mode 100644 nixos/modules/programs/nekoray.nix
 create mode 100644 nixos/modules/programs/throne.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ab964994d908..1106c3986e13 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -269,7 +269,6 @@
   ./programs/nano.nix
   ./programs/nautilus-open-any-terminal.nix
   ./programs/nbd.nix
-  ./programs/nekoray.nix
   ./programs/neovim.nix
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
@@ -327,6 +326,7 @@
   ./programs/systemtap.nix
   ./programs/tcpdump.nix
   ./programs/television.nix
+  ./programs/throne.nix
   ./programs/thunar.nix
   ./programs/thunderbird.nix
   ./programs/tmux.nix
diff --git a/nixos/modules/programs/nekoray.nix b/nixos/modules/programs/nekoray.nix
deleted file mode 100644
index e5ad81b950aa..000000000000
--- a/nixos/modules/programs/nekoray.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-
-let
-  cfg = config.programs.nekoray;
-in
-{
-  options = {
-    programs.nekoray = {
-      enable = lib.mkEnableOption "nekoray, a GUI proxy configuration manager";
-
-      package = lib.mkPackageOption pkgs "nekoray" { };
-
-      tunMode = {
-        enable = lib.mkEnableOption "TUN mode of nekoray";
-
-        setuid = lib.mkEnableOption ''
-          setting suid bit for nekobox_core to run as root, which is less
-          secure than default setcap method but closer to upstream assumptions.
-          Enable this if you find the default setcap method configured in
-          this module doesn't work for you
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    security.wrappers.nekobox_core = lib.mkIf cfg.tunMode.enable {
-      source = "${cfg.package}/share/nekoray/nekobox_core";
-      owner = "root";
-      group = "root";
-      setuid = lib.mkIf cfg.tunMode.setuid true;
-      # Taken from https://github.com/SagerNet/sing-box/blob/dev-next/release/config/sing-box.service
-      capabilities = lib.mkIf (
-        !cfg.tunMode.setuid
-      ) "cap_net_admin,cap_net_raw,cap_net_bind_service,cap_sys_ptrace,cap_dac_read_search+ep";
-    };
-
-    # avoid resolvectl password prompt popping up three times
-    # https://github.com/SagerNet/sing-tun/blob/0686f8c4f210f4e7039c352d42d762252f9d9cf5/tun_linux.go#L1062
-    # We use a hack here to determine whether the requested process is nekobox_core
-    # Detect whether its capabilities contain at least `net_admin` and `net_raw`.
-    # This does not reduce security, as we can already bypass `resolved` with them.
-    # Alternatives to consider:
-    # 1. Use suid to execute as a specific user, and check username with polkit.
-    #    However, NixOS module doesn't let us to set setuid and capabilities at the
-    #    same time, and it's tricky to make both work together because of some security
-    #    considerations in the kernel.
-    # 2. Check cmdline to get executable path. This is insecure because the process can
-    #    change its own cmdline. `/proc/<pid>/exe` is reliable but kernel forbids
-    #    checking that entry of process from different users, and polkit runs `spawn`
-    #    as an unprivileged user.
-    # 3. Put nekobox_core into a systemd service, and let polkit check service name.
-    #    This is the most secure and convenient way but requires heavy modification
-    #    to nekoray source code. Would be good to let upstream support that eventually.
-    security.polkit.extraConfig =
-      lib.mkIf (cfg.tunMode.enable && (!cfg.tunMode.setuid) && config.services.resolved.enable)
-        ''
-          polkit.addRule(function(action, subject) {
-            const allowedActionIds = [
-              "org.freedesktop.resolve1.set-domains",
-              "org.freedesktop.resolve1.set-default-route",
-              "org.freedesktop.resolve1.set-dns-servers"
-            ];
-
-            if (allowedActionIds.indexOf(action.id) !== -1) {
-              try {
-                var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
-                var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
-                if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
-                  return polkit.Result.YES;
-                } else {
-                  return polkit.Result.NOT_HANDLED;
-                }
-              } catch (e) {
-                return polkit.Result.NOT_HANDLED;
-              }
-            }
-          })
-        '';
-  };
-
-  meta.maintainers = with lib.maintainers; [ aleksana ];
-}
diff --git a/nixos/modules/programs/throne.nix b/nixos/modules/programs/throne.nix
new file mode 100644
index 000000000000..0a9e1a599eeb
--- /dev/null
+++ b/nixos/modules/programs/throne.nix
@@ -0,0 +1,95 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.throne;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "nekoray" ] [ "programs" "throne" ])
+  ];
+
+  options = {
+    programs.throne = {
+      enable = lib.mkEnableOption "Throne, a GUI proxy configuration manager";
+
+      package = lib.mkPackageOption pkgs "throne" { };
+
+      tunMode = {
+        enable = lib.mkEnableOption "TUN mode of Throne";
+
+        setuid = lib.mkEnableOption ''
+          setting suid bit for throne-core to run as root, which is less
+          secure than default setcap method but closer to upstream assumptions.
+          Enable this if you find the default setcap method configured in
+          this module doesn't work for you
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    security.wrappers.throne-core = lib.mkIf cfg.tunMode.enable {
+      source = "${cfg.package}/share/throne/Core";
+      owner = "root";
+      group = "root";
+      setuid = lib.mkIf cfg.tunMode.setuid true;
+      # Taken from https://github.com/SagerNet/sing-box/blob/dev-next/release/config/sing-box.service
+      capabilities = lib.mkIf (
+        !cfg.tunMode.setuid
+      ) "cap_net_admin,cap_net_raw,cap_net_bind_service,cap_sys_ptrace,cap_dac_read_search+ep";
+    };
+
+    # avoid resolvectl password prompt popping up three times
+    # https://github.com/SagerNet/sing-tun/blob/0686f8c4f210f4e7039c352d42d762252f9d9cf5/tun_linux.go#L1062
+    # We use a hack here to determine whether the requested process is throne-core
+    # Detect whether its capabilities contain at least `net_admin` and `net_raw`.
+    # This does not reduce security, as we can already bypass `resolved` with them.
+    # Alternatives to consider:
+    # 1. Use suid to execute as a specific user, and check username with polkit.
+    #    However, NixOS module doesn't let us to set setuid and capabilities at the
+    #    same time, and it's tricky to make both work together because of some security
+    #    considerations in the kernel.
+    # 2. Check cmdline to get executable path. This is insecure because the process can
+    #    change its own cmdline. `/proc/<pid>/exe` is reliable but kernel forbids
+    #    checking that entry of process from different users, and polkit runs `spawn`
+    #    as an unprivileged user.
+    # 3. Put throne-core into a systemd service, and let polkit check service name.
+    #    This is the most secure and convenient way but requires heavy modification
+    #    to Throne source code. Would be good to let upstream support that eventually.
+    security.polkit.extraConfig =
+      lib.mkIf (cfg.tunMode.enable && (!cfg.tunMode.setuid) && config.services.resolved.enable)
+        ''
+          polkit.addRule(function(action, subject) {
+            const allowedActionIds = [
+              "org.freedesktop.resolve1.set-domains",
+              "org.freedesktop.resolve1.set-default-route",
+              "org.freedesktop.resolve1.set-dns-servers"
+            ];
+
+            if (allowedActionIds.indexOf(action.id) !== -1) {
+              try {
+                var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
+                var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
+                if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
+                  return polkit.Result.YES;
+                } else {
+                  return polkit.Result.NOT_HANDLED;
+                }
+              } catch (e) {
+                return polkit.Result.NOT_HANDLED;
+              }
+            }
+          })
+        '';
+  };
+
+  meta.maintainers = with lib.maintainers; [ aleksana ];
+}
