From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/service: add systemd compatibility layer
Date: Wed, 16 Sep 2026 20:23:43 +0000
Message-ID: <564014.patch.080265cd5f7b@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/080265cd5f7b8d1aca49174c4abb672c7462f51f
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../system/service/init-system-eval-check.nix |  23 +++
 .../modules/system/service/systemd-compat.nix | 194 ++++++++++++++++++
 3 files changed, 218 insertions(+)
 create mode 100644 nixos/modules/system/service/systemd-compat.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9baa7cf9bfaa..0ffa2a6c0922 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2043,6 +2043,7 @@
   ./system/service/dinit/system.nix
   ./system/service/runit/system.nix
   ./system/service/s6/system.nix
+  ./system/service/systemd-compat.nix
   ./tasks/auto-upgrade.nix
   ./tasks/bcache.nix
   ./tasks/cpu-freq.nix
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
index 942433b3843f..643273e19749 100644
--- a/nixos/modules/system/service/init-system-eval-check.nix
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -48,6 +48,23 @@ let
   dinit = machine "dinit";
   runit = machine "runit";
   s6 = machine "s6";
+  dinitCompat = (import (root + "/nixos/lib/eval-config.nix") {
+    system = "x86_64-linux";
+    modules = [
+      baseServices
+      {
+        system.initSystem = "dinit";
+        system.systemdCompatibility.enable = true;
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
+      }
+    ];
+  }).config;
 in
 # default: systemd backend, exactly as before
 assert default.systemd.units ? "web.service";
@@ -73,4 +90,10 @@ assert s6.system.build.s6Services.outPath != "";
 assert s6.system.build.s6RcDb.outPath != "";
 assert !(s6.systemd.units ? "web.service");
 
+# systemd compatibility layer (opt-in) with a non-systemd backend
+assert dinitCompat.system.build.systemdCompatibilityLayer.outPath != "";
+assert dinitCompat.environment.systemPackages != [ ];
+assert dinitCompat.environment.etc ? "dinit.d/systemd-compat";
+assert builtins.match ".*systemd-compat-dbus.*" dinitCompat.environment.etc."dinit.d/systemd-compat".text != null;
+
 "ok"
\ No newline at end of file
diff --git a/nixos/modules/system/service/systemd-compat.nix b/nixos/modules/system/service/systemd-compat.nix
new file mode 100644
index 000000000000..fd536d93788e
--- /dev/null
+++ b/nixos/modules/system/service/systemd-compat.nix
@@ -0,0 +1,194 @@
+# Systemd compatibility layer for non-systemd service backends.
+#
+# When `system.systemdCompatibility.enable` is set (and `system.initSystem` is
+# not "systemd"), this module provides:
+#
+#   - `system.build.systemdCompatibilityLayer`, a derivation with shim
+#     binaries (`systemctl`, `systemd-run`, `journalctl`, `systemd-notify`,
+#     `loginctl`, `systemd-analyze`) that translate the systemd CLI surface to
+#     the active service backend's tools. The shims are added to the system
+#     PATH via `environment.systemPackages` (opt-in, off by default).
+#   - a `systemd-compat` modular service in the active backend that keeps the
+#     system D-Bus bus supervised (dbus-daemon) so D-Bus based software keeps
+#     working when systemd is not the init system.
+#
+# With `system.initSystem = "systemd"` (the default), nothing changes and
+# compatibility code is not built.
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.system.systemdCompatibility;
+  initSystem = config.system.initSystem;
+
+  # backend CLI translation table ------------------------------------------
+  # Each entry maps a backend name to: the package providing the control
+  # tool, the tool path, and command templates. Unit names are matched
+  # without their type suffix.
+  backend = {
+    dinit = rec {
+      package = pkgs.dinit;
+      ctl = "${package}/bin/dinitctl";
+      stop = name: "${ctl} stop ${name}";
+      start = name: "${ctl} start ${name}";
+      restart = name: "${ctl} restart ${name}";
+      status = name: "${ctl} status ${name}";
+      reboot = "${package}/bin/shutdown -r now";
+      poweroff = "${package}/bin/shutdown -p now";
+      logs = name: ''
+        echo "dinit logs service (dinitctl show ${name}; catlog via dinitctl)" >&2
+        ${ctl} show ${name} || true
+      '';
+    };
+    runit = rec {
+      package = pkgs.runit;
+      ctl = "${package}/bin/sv";
+      stop = name: "${ctl} down /etc/runit/services/${name}";
+      start = name: "${ctl} up /etc/runit/services/${name}";
+      restart = name: "${ctl} restart /etc/runit/services/${name}";
+      status = name: "${ctl} status /etc/runit/services/${name}";
+      reboot = "${pkgs.busybox}/bin/reboot";
+      poweroff = "${pkgs.busybox}/bin/poweroff";
+      logs = name: ''
+        echo "runit logs for ${name}: svlogd output under /etc/runit/services/${name}/log" >&2
+      '';
+    };
+    s6 = rec {
+      package = pkgs.s6-rc;
+      ctl = "${package}/bin/s6-rc";
+      stop = name: "${ctl} -d change ${name}";
+      start = name: "${ctl} -u change ${name}";
+      restart = name: "${ctl} -d change ${name} && ${ctl} -u change ${name}";
+      status = name: "${pkgs.s6}/bin/s6-svstat /run/service/${name}";
+      reboot = "${pkgs.s6-linux-init}/bin/s6-reboot";
+      poweroff = "${pkgs.s6-linux-init}/bin/s6-poweroff";
+      logs = name: ''
+        echo "s6 logs for ${name}: s6-log sink, consult the service's log/current" >&2
+      '';
+    };
+  }.${initSystem};
+
+
+  shims = pkgs.runCommand "systemd-compat-layer" { } (
+    let
+      tool =
+        name: body:
+        ''
+          mkdir -p $out/bin
+          cat > $out/bin/${name} <<'SHIMEOF'
+          #!${pkgs.runtimeShell}
+          # NixOS systemd compatibility shim for the ${initSystem} backend.
+          ${body}
+          SHIMEOF
+          chmod +x $out/bin/${name}
+        '';
+    in
+    ''
+      ${tool "systemctl" ''
+        cmd=''${1:-}
+        case "''$cmd" in
+          start|stop|restart|status|is-active)
+            shift
+            for u in "$@"; do
+              u="''${u%.service}"
+              u="''${u%.socket}"
+              case "''$cmd" in
+                start) ${backend.start "$u"} ;;
+                stop) ${backend.stop "$u"} ;;
+                restart) ${backend.restart "$u"} ;;
+                *) ${backend.status "$u"} ;;
+              esac
+            done
+            ;;
+          is-enabled) echo 'enabled (NixOS-managed services are always enabled)' ;;
+          enable|disable|preset|mask|unmask) echo "note: service enablement is managed by NixOS; nothing to do" ;;
+          daemon-reload) echo "note: ${backend.ctl} does not need a reload" ;;
+          reboot) exec ${backend.reboot} ;;
+          poweroff) exec ${backend.poweroff} ;;
+          halt) exec ${backend.poweroff} ;;
+          list-units) echo "note: list units with ${backend.ctl}" ; ${backend.ctl} status || true ;;
+          *)
+            echo "systemctl (${initSystem} shim): unsupported command '$cmd'" >&2
+            echo "supported: start, stop, restart, status, is-active, enable, disable, daemon-reload, reboot, poweroff" >&2
+            exit 1 ;;
+        esac
+      ''}
+      ${tool "systemd-run" ''
+        echo "systemd-run (${initSystem} shim): transient services are not supported; define a modular service in system.services instead." >&2
+        exit 2
+      ''}
+      ${tool "journalctl" ''
+        echo "journalctl (${initSystem} shim): systemd journal is not available under ${initSystem}." >&2
+      ''}
+      ${tool "systemd-notify" ''
+        # The s6 backend supports the SKA fd 4 notification protocol; under
+        # other backends this shim is a no-op success.
+        exit 0
+      ''}
+      ${tool "loginctl" ''
+        echo "loginctl (${initSystem} shim): seat/login management is handled by the display manager." >&2
+        exit 0
+      ''}
+      ${tool "systemd-analyze" ''
+        echo "systemd-analyze (${initSystem} shim): timing analysis is not available under ${initSystem}." >&2
+        exit 0
+      ''}
+    ''
+  );
+
+  dbusService = pkgs.writeShellScript "systemd-compat-dbus" ''
+    exec ${pkgs.dbus}/bin/dbus-daemon --system --nofork
+  '';
+in
+{
+  _class = "nixos";
+
+  options.system.systemdCompatibility = lib.mkOption {
+    type = lib.types.submodule {
+      options.enable = lib.mkEnableOption ''
+        the systemd compatibility layer (shims for systemctl and related
+        commands, and a supervised D-Bus service) when a non-systemd
+        service backend is selected via system.initSystem
+      '';
+    };
+    default = { };
+    description = ''
+      Compatibility layer for software that expects systemd, when NixOS runs
+      with an alternative init system backend.
+    '';
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = initSystem != "systemd";
+        message = ''
+          system.systemdCompatibility.enable requires system.initSystem to be
+          set to a non-systemd backend (dinit, runit or s6); systemd does not
+          need a compatibility layer.
+        '';
+      }
+    ];
+
+    environment.systemPackages = [ shims ];
+
+    system.build.systemdCompatibilityLayer = shims;
+
+    # Keep the system bus supervised by the active backend, with a restart
+    # policy like systemd's dbus.service.
+    system.services.systemd-compat = {
+      process = {
+        argv = [ dbusService ];
+        type = "simple";
+      };
+      restart = {
+        policy = "on-failure";
+        delay = 5;
+      };
+    };
+  };
+}
\ No newline at end of file
