From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/modular-services: split system-specific config out of pure pkgs modules
Date: Sat, 11 Jul 2026 21:34:56 +0000
Message-ID: <540863.patch.bacd29bf59b6@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863/commits/bacd29bf59b6d33670f0e7c29919d65c6701f601
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each `pkgs/**/service.nix` modular service mixed two concerns: pure config
against the generic modular-services interface, and system-specific hacks (a
trailing `optionalAttrs (options ? systemd)` block, plus a `finit` block in
php-fpm). Keep the `pkgs` modules pure and relocate the NixOS/systemd parts into
`nixos/modules/system/service/modular/<pkg>/<svc>/`, since they are
NixOS-specific and `pkgs` must not depend on `nixos`.

Per service instance, `<svc>/default.nix` imports the pure base from
`pkgs.<name>.services.<svc>`, and `<svc>/system.nix` layers the systemd config
on top. The file paths and attrpaths encode a `.system` variant, leaving room
for a future `.user` variant (nixpkgs #524517). Composition is explicit: a
consumer imports the environment-specific variant it wants, so the systemd
config is unconditional and the `optionalAttrs` gating is gone.

The registry `modular/default.nix` maps `<pkg>.<service>.system` and is exposed
through `flake.nix` (`nixosModules.modularServices`) and `nixos/lib`
(`lib.nixos.modularServices`). Every modular service is enumerated, including the
ones with no system-specific config (holo-daemon, python-http-server), so the
directory advertises which services are supported on the NixOS system
environment.

Service submodules deliberately omit a `pkgs` module argument, so `pkgs` is
threaded to the root service via `extraRootSpecialArgs` for the variants to pull
in their pure base. The finit block is dropped entirely. `php-fpm`'s reload uses
`systemd.mainExecReload` rather than a raw `serviceConfig.ExecReload`, and
`coreutils` is dropped from the pure php module (obtained from the variant's own
`pkgs`). The documentation registry and the modular-service tests render/import
the `.system` variants.

Assisted-by: Claude:claude-opus-4-8

Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/lib/default.nix                         |  5 ++
 .../autopush-rs/autoconnect/default.nix       |  5 ++
 .../autopush-rs/autoconnect/system.nix        | 55 +++++++++++++++++
 .../autopush-rs/autoendpoint/default.nix      |  5 ++
 .../autopush-rs/autoendpoint/system.nix       | 55 +++++++++++++++++
 .../system/service/modular/default.nix        | 26 ++++++++
 .../modular/ghostunnel/default/default.nix    |  5 ++
 .../modular/ghostunnel/default/system.nix     | 38 ++++++++++++
 .../modular/git-pages/default/default.nix     |  5 ++
 .../modular/git-pages/default/system.nix      | 61 +++++++++++++++++++
 .../modular/holo-daemon/default/default.nix   |  5 ++
 .../modular/holo-daemon/default/system.nix    |  8 +++
 .../modular/ktls-utils/default/default.nix    |  5 ++
 .../modular/ktls-utils/default/system.nix     | 20 ++++++
 .../service/modular/php/default/default.nix   |  5 ++
 .../service/modular/php/default/system.nix    | 21 +++++++
 .../python-http-server/default/default.nix    |  7 +++
 .../python-http-server/default/system.nix     |  8 +++
 .../service/modular/snid/default/default.nix  |  5 ++
 .../service/modular/snid/default/system.nix   | 17 ++++++
 .../modular/trailbase/default/default.nix     |  5 ++
 .../modular/trailbase/default/system.nix      | 22 +++++++
 .../system/service/systemd/defaults.nix       | 26 ++++++++
 .../modules/system/service/systemd/system.nix |  8 +++
 nixos/tests/autopush-rs.nix                   |  4 +-
 nixos/tests/ghostunnel-modular.nix            |  6 +-
 nixos/tests/git-pages.nix                     |  4 +-
 nixos/tests/holo-daemon-modular.nix           |  4 +-
 nixos/tests/modular-service-etc/test.nix      |  4 +-
 nixos/tests/php/fpm-modular.nix               |  2 +-
 nixos/tests/snid.nix                          |  4 +-
 nixos/tests/tlshd.nix                         |  8 +--
 nixos/tests/trailbase/default.nix             |  4 +-
 .../au/autopush-rs/service-autoconnect.nix    | 51 ----------------
 .../au/autopush-rs/service-autoendpoint.nix   | 51 ----------------
 pkgs/by-name/gh/ghostunnel/service.nix        | 37 +----------
 pkgs/by-name/gi/git-pages/service.nix         | 47 --------------
 pkgs/by-name/kt/ktls-utils/service.nix        | 16 -----
 pkgs/by-name/sn/snid/service.nix              | 13 ----
 pkgs/by-name/tr/trailbase/service.nix         | 18 ------
 pkgs/development/interpreters/php/generic.nix |  3 +-
 pkgs/development/interpreters/php/service.nix | 27 +-------
 42 files changed, 445 insertions(+), 280 deletions(-)
 create mode 100644 nixos/modules/system/service/modular/autopush-rs/autoconnect/default.nix
 create mode 100644 nixos/modules/system/service/modular/autopush-rs/autoconnect/system.nix
 create mode 100644 nixos/modules/system/service/modular/autopush-rs/autoendpoint/default.nix
 create mode 100644 nixos/modules/system/service/modular/autopush-rs/autoendpoint/system.nix
 create mode 100644 nixos/modules/system/service/modular/default.nix
 create mode 100644 nixos/modules/system/service/modular/ghostunnel/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/ghostunnel/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/git-pages/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/git-pages/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/holo-daemon/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/holo-daemon/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/ktls-utils/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/ktls-utils/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/php/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/php/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/python-http-server/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/python-http-server/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/snid/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/snid/default/system.nix
 create mode 100644 nixos/modules/system/service/modular/trailbase/default/default.nix
 create mode 100644 nixos/modules/system/service/modular/trailbase/default/system.nix
 create mode 100644 nixos/modules/system/service/systemd/defaults.nix

diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
index c6970b05514e..112432b43500 100644
--- a/nixos/lib/default.nix
+++ b/nixos/lib/default.nix
@@ -39,4 +39,9 @@ in
     runTest
     ;
 
+  # Environment-specific variants of the modular services, keyed by
+  # `<pkg>.<service>.<environment>`. See
+  # nixos/modules/system/service/modular/default.nix.
+  modularServices = import ../modules/system/service/modular;
+
 }
diff --git a/nixos/modules/system/service/modular/autopush-rs/autoconnect/default.nix b/nixos/modules/system/service/modular/autopush-rs/autoconnect/default.nix
new file mode 100644
index 000000000000..ee599ed75c98
--- /dev/null
+++ b/nixos/modules/system/service/modular/autopush-rs/autoconnect/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.autopush-rs.services.autoconnect ];
+}
diff --git a/nixos/modules/system/service/modular/autopush-rs/autoconnect/system.nix b/nixos/modules/system/service/modular/autopush-rs/autoconnect/system.nix
new file mode 100644
index 000000000000..4405583ec976
--- /dev/null
+++ b/nixos/modules/system/service/modular/autopush-rs/autoconnect/system.nix
@@ -0,0 +1,55 @@
+{ ... }:
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    systemd.service = {
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+
+        #hardening
+        MemoryDenyWriteExecute = true;
+        StateDirectoryMode = 0700;
+        UMask = 077;
+        DynamicUser = true;
+        PrivateUsers = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "full";
+        ProtectHome = true;
+        NoNewPrivileges = true;
+        RuntimeDirectoryMode = 755;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        SystemCallArchitectures = "native";
+
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+
+        SystemCallFilter = [
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@raw-io"
+          "~@reboot"
+          "~@swap"
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/autopush-rs/autoendpoint/default.nix b/nixos/modules/system/service/modular/autopush-rs/autoendpoint/default.nix
new file mode 100644
index 000000000000..73b901c9176b
--- /dev/null
+++ b/nixos/modules/system/service/modular/autopush-rs/autoendpoint/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.autopush-rs.services.autoendpoint ];
+}
diff --git a/nixos/modules/system/service/modular/autopush-rs/autoendpoint/system.nix b/nixos/modules/system/service/modular/autopush-rs/autoendpoint/system.nix
new file mode 100644
index 000000000000..4405583ec976
--- /dev/null
+++ b/nixos/modules/system/service/modular/autopush-rs/autoendpoint/system.nix
@@ -0,0 +1,55 @@
+{ ... }:
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    systemd.service = {
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+
+        #hardening
+        MemoryDenyWriteExecute = true;
+        StateDirectoryMode = 0700;
+        UMask = 077;
+        DynamicUser = true;
+        PrivateUsers = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "full";
+        ProtectHome = true;
+        NoNewPrivileges = true;
+        RuntimeDirectoryMode = 755;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        SystemCallArchitectures = "native";
+
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+
+        SystemCallFilter = [
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@raw-io"
+          "~@reboot"
+          "~@swap"
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/default.nix b/nixos/modules/system/service/modular/default.nix
new file mode 100644
index 000000000000..8bb57c85b09d
--- /dev/null
+++ b/nixos/modules/system/service/modular/default.nix
@@ -0,0 +1,26 @@
+# Aggregation registry for modular services, keyed by
+# `<pkg>.<service>.<environment>`.
+#
+# Each service instance (matching `passthru.services.<name>`) gets an entry per
+# supported environment. Today only the `system` (NixOS system) environment is
+# provided; a future `user` environment sits alongside it.
+#
+# Every modular service is enumerated here - including those with no
+# environment-specific configuration - so the directory advertises which
+# services are supported on the NixOS system environment.
+{
+  system = {
+    ghostunnel.default = import ./ghostunnel/default/system.nix;
+    snid.default = import ./snid/default/system.nix;
+    ktls-utils.default = import ./ktls-utils/default/system.nix;
+    autopush-rs = {
+      autoconnect = import ./autopush-rs/autoconnect/system.nix;
+      autoendpoint = import ./autopush-rs/autoendpoint/system.nix;
+    };
+    php.default = import ./php/default/system.nix;
+    holo-daemon.default = import ./holo-daemon/default/system.nix;
+    python-http-server.default = import ./python-http-server/default/system.nix;
+    git-pages.default = import ./git-pages/default/system.nix;
+    trailbase.default = import ./trailbase/default/system.nix;
+  };
+}
diff --git a/nixos/modules/system/service/modular/ghostunnel/default/default.nix b/nixos/modules/system/service/modular/ghostunnel/default/default.nix
new file mode 100644
index 000000000000..9301c2ffee8f
--- /dev/null
+++ b/nixos/modules/system/service/modular/ghostunnel/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.ghostunnel.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/ghostunnel/default/system.nix b/nixos/modules/system/service/modular/ghostunnel/default/system.nix
new file mode 100644
index 000000000000..ad8333985285
--- /dev/null
+++ b/nixos/modules/system/service/modular/ghostunnel/default/system.nix
@@ -0,0 +1,38 @@
+{ lib, config, ... }:
+let
+  inherit (lib) optional concatStringsSep;
+  cfg = config.ghostunnel;
+  # Build credential flags with systemd variable substitution
+  credentialFlags = concatStringsSep " " (
+    optional (cfg.keystore != null) "--keystore=\${CREDENTIALS_DIRECTORY}/keystore"
+    ++ optional (cfg.cert != null) "--cert=\${CREDENTIALS_DIRECTORY}/cert"
+    ++ optional (cfg.key != null) "--key=\${CREDENTIALS_DIRECTORY}/key"
+    ++ optional (cfg.cacert != null) "--cacert=\${CREDENTIALS_DIRECTORY}/cacert"
+  );
+in
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    # Use mainExecStart to add credential flags with systemd variable substitution
+    systemd.mainExecStart =
+      config.systemd.lib.escapeSystemdExecArgs config.process.argv
+      + lib.optionalString (credentialFlags != "") " ${credentialFlags}";
+
+    systemd.service = {
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "always";
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        DynamicUser = true;
+        LoadCredential =
+          optional (cfg.keystore != null) "keystore:${cfg.keystore}"
+          ++ optional (cfg.cert != null) "cert:${cfg.cert}"
+          ++ optional (cfg.key != null) "key:${cfg.key}"
+          ++ optional (cfg.cacert != null) "cacert:${cfg.cacert}";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/git-pages/default/default.nix b/nixos/modules/system/service/modular/git-pages/default/default.nix
new file mode 100644
index 000000000000..29cbc15c2465
--- /dev/null
+++ b/nixos/modules/system/service/modular/git-pages/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.git-pages.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/git-pages/default/system.nix b/nixos/modules/system/service/modular/git-pages/default/system.nix
new file mode 100644
index 000000000000..1dd2421d649b
--- /dev/null
+++ b/nixos/modules/system/service/modular/git-pages/default/system.nix
@@ -0,0 +1,61 @@
+{
+  config,
+  lib,
+  name,
+  ...
+}:
+let
+  cfg = config.git-pages;
+  configFile = "git-pages.toml";
+  configOutPath = config.configData.${configFile}.path;
+in
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    systemd.service = {
+      description = "Forge-agnostic static site server";
+      documentation = [ "https://git-pages.org/running-a-server/" ];
+
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ config.configData."${configFile}".source ];
+
+      serviceConfig = {
+        Restart = "always";
+
+        StateDirectory = name;
+        WorkingDirectory = "%S/${name}";
+        BindReadOnlyPaths = [ configOutPath ];
+
+        LoadCredential = lib.optional (cfg.secretFile != null) "secrets.toml:${cfg.secretFile}";
+
+        User = name;
+        DynamicUser = true;
+
+        # systemd service hardening
+        ProtectHome = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        ProtectKernelLogs = true;
+        ProtectKernelTunables = true;
+        ProtectHostname = true;
+        ProtectKernelModules = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/holo-daemon/default/default.nix b/nixos/modules/system/service/modular/holo-daemon/default/default.nix
new file mode 100644
index 000000000000..7d65c6d0c346
--- /dev/null
+++ b/nixos/modules/system/service/modular/holo-daemon/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.holo-daemon.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/holo-daemon/default/system.nix b/nixos/modules/system/service/modular/holo-daemon/default/system.nix
new file mode 100644
index 000000000000..ffdd1e531bb9
--- /dev/null
+++ b/nixos/modules/system/service/modular/holo-daemon/default/system.nix
@@ -0,0 +1,8 @@
+{ ... }:
+{
+  # holo-daemon has no system (NixOS) specific configuration; this variant
+  # exists so the service is advertised as supported on the NixOS system
+  # environment.
+  _class = "service";
+  imports = [ ./default.nix ];
+}
diff --git a/nixos/modules/system/service/modular/ktls-utils/default/default.nix b/nixos/modules/system/service/modular/ktls-utils/default/default.nix
new file mode 100644
index 000000000000..1ad8096456c8
--- /dev/null
+++ b/nixos/modules/system/service/modular/ktls-utils/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.ktls-utils.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/ktls-utils/default/system.nix b/nixos/modules/system/service/modular/ktls-utils/default/system.nix
new file mode 100644
index 000000000000..136c832beb89
--- /dev/null
+++ b/nixos/modules/system/service/modular/ktls-utils/default/system.nix
@@ -0,0 +1,20 @@
+{ ... }:
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    systemd.service = {
+      description = "Handshake service for kernel TLS consumers";
+      documentation = [ "man:tlshd(8)" ];
+      unitConfig.DefaultDependencies = false;
+      before = [ "remote-fs-pre.target" ];
+      wantedBy = [ "remote-fs.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+        DynamicUser = true;
+        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
+        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/php/default/default.nix b/nixos/modules/system/service/modular/php/default/default.nix
new file mode 100644
index 000000000000..7e31690723b7
--- /dev/null
+++ b/nixos/modules/system/service/modular/php/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.php.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/php/default/system.nix b/nixos/modules/system/service/modular/php/default/system.nix
new file mode 100644
index 000000000000..e1f92b4b6ad5
--- /dev/null
+++ b/nixos/modules/system/service/modular/php/default/system.nix
@@ -0,0 +1,21 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    # Reload signal for php-fpm; sets systemd's `ExecReload`.
+    systemd.mainExecReload = "${pkgs.coreutils}/bin/kill -USR2 $MAINPID";
+
+    systemd.service = {
+      after = [ "network.target" ];
+      documentation = [ "man:php-fpm(8)" ];
+
+      serviceConfig = {
+        Type = "notify";
+        RuntimeDirectory = "php-fpm";
+        RuntimeDirectoryPreserve = true;
+        Restart = "always";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/python-http-server/default/default.nix b/nixos/modules/system/service/modular/python-http-server/default/default.nix
new file mode 100644
index 000000000000..2198cc8e2644
--- /dev/null
+++ b/nixos/modules/system/service/modular/python-http-server/default/default.nix
@@ -0,0 +1,7 @@
+{ ... }:
+{
+  # python-http-server is a test-only service with no package `services` attr,
+  # so the pure base is imported by path rather than via `pkgs.<name>.services`.
+  _class = "service";
+  imports = [ ../../../../../../tests/modular-service-etc/python-http-server.nix ];
+}
diff --git a/nixos/modules/system/service/modular/python-http-server/default/system.nix b/nixos/modules/system/service/modular/python-http-server/default/system.nix
new file mode 100644
index 000000000000..75c45e4145df
--- /dev/null
+++ b/nixos/modules/system/service/modular/python-http-server/default/system.nix
@@ -0,0 +1,8 @@
+{ ... }:
+{
+  # python-http-server has no system (NixOS) specific configuration; this variant
+  # exists so the service is advertised as supported on the NixOS system
+  # environment.
+  _class = "service";
+  imports = [ ./default.nix ];
+}
diff --git a/nixos/modules/system/service/modular/snid/default/default.nix b/nixos/modules/system/service/modular/snid/default/default.nix
new file mode 100644
index 000000000000..fae7e00c3857
--- /dev/null
+++ b/nixos/modules/system/service/modular/snid/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.snid.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/snid/default/system.nix b/nixos/modules/system/service/modular/snid/default/system.nix
new file mode 100644
index 000000000000..d8f7abe21859
--- /dev/null
+++ b/nixos/modules/system/service/modular/snid/default/system.nix
@@ -0,0 +1,17 @@
+{ ... }:
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    systemd.service = {
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+        DynamicUser = true;
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/modular/trailbase/default/default.nix b/nixos/modules/system/service/modular/trailbase/default/default.nix
new file mode 100644
index 000000000000..f846aead7893
--- /dev/null
+++ b/nixos/modules/system/service/modular/trailbase/default/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, ... }:
+{
+  _class = "service";
+  imports = [ pkgs.trailbase.services.default ];
+}
diff --git a/nixos/modules/system/service/modular/trailbase/default/system.nix b/nixos/modules/system/service/modular/trailbase/default/system.nix
new file mode 100644
index 000000000000..db6213c946c3
--- /dev/null
+++ b/nixos/modules/system/service/modular/trailbase/default/system.nix
@@ -0,0 +1,22 @@
+{ ... }:
+{
+  _class = "service";
+  imports = [ ./default.nix ];
+  config = {
+    systemd.service = {
+      description = "TrailBase";
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        DynamicUser = true;
+        StateDirectory = "trailbase";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "%S/trailbase";
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/system/service/systemd/defaults.nix b/nixos/modules/system/service/systemd/defaults.nix
new file mode 100644
index 000000000000..18fb5a44ace9
--- /dev/null
+++ b/nixos/modules/system/service/systemd/defaults.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  ...
+}:
+let
+  inherit (lib) types;
+in
+{
+  _class = "nixos";
+
+  options.modularServices = lib.mkOption {
+    type = types.attrsOf (types.attrsOf types.deferredModule);
+    description = ''
+      Environment-specific variant of the [modular
+      services](https://nixos.org/manual/nixos/unstable/#modular-services),
+      keyed by `<pkg>.<service>`.
+
+      Import the variant matching the target environment, e.g.:
+
+      ```nix
+      imports = [ config.modularServices.ghostunnel.default ];
+      ```
+    '';
+    default = (import ../modular).system;
+  };
+}
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b0b49b98e500..4f981c879a30 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -68,12 +68,20 @@ let
     ];
     extraRootSpecialArgs = {
       systemdPackage = config.systemd.package;
+      # Exposed so environment-specific service variants under
+      # `nixos/modules/system/service/modular/` can pull in their pure base from
+      # `pkgs.<name>.services.<svc>`.
+      inherit pkgs;
     };
   };
 in
 {
   _class = "nixos";
 
+  imports = [
+    ./defaults.nix
+  ];
+
   # First half of the magic: mix systemd logic into the otherwise abstract services
   options = {
     system.services = mkOption {
diff --git a/nixos/tests/autopush-rs.nix b/nixos/tests/autopush-rs.nix
index a77702ff3505..f04af0a25bd4 100644
--- a/nixos/tests/autopush-rs.nix
+++ b/nixos/tests/autopush-rs.nix
@@ -17,7 +17,7 @@
         };
         system.services.autopush-autoconnect = {
           imports = [
-            pkgs.autopush-rs.services.autoconnect
+            config.modularServices.autopush-rs.autoconnect
           ];
           autoconnect.settings = {
             #do not use this key in production!!!
@@ -28,7 +28,7 @@
         };
         system.services.autopush-autoendpoint = {
           imports = [
-            pkgs.autopush-rs.services.autoendpoint
+            config.modularServices.autopush-rs.autoendpoint
           ];
           autoendpoint.settings = {
             #do not use this key in production!!!
diff --git a/nixos/tests/ghostunnel-modular.nix b/nixos/tests/ghostunnel-modular.nix
index 7fa301168a46..20f86456bffe 100644
--- a/nixos/tests/ghostunnel-modular.nix
+++ b/nixos/tests/ghostunnel-modular.nix
@@ -14,10 +14,10 @@
         networking.firewall.allowedTCPPorts = [ 80 ];
       };
     service =
-      { pkgs, ... }:
+      { config, ... }:
       {
         system.services."ghostunnel-plain-old" = {
-          imports = [ pkgs.ghostunnel.services.default ];
+          imports = [ config.modularServices.ghostunnel.default ];
           ghostunnel = {
             listen = "0.0.0.0:443";
             cert = "/root/service-cert.pem";
@@ -28,7 +28,7 @@
           };
         };
         system.services."ghostunnel-client-cert" = {
-          imports = [ pkgs.ghostunnel.services.default ];
+          imports = [ config.modularServices.ghostunnel.default ];
           ghostunnel = {
             listen = "0.0.0.0:1443";
             cert = "/root/service-cert.pem";
diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
index a7707dfbe215..ea2ef71a1a02 100644
--- a/nixos/tests/git-pages.nix
+++ b/nixos/tests/git-pages.nix
@@ -2,11 +2,11 @@
 {
   name = "git-pages-modular-service";
 
-  nodes.machine = { pkgs, ... }: {
+  nodes.machine = { config, pkgs, ... }: {
     environment.systemPackages = [ pkgs.curl ];
 
     system.services.git-pages = {
-      imports = [ pkgs.git-pages.services.default ];
+      imports = [ config.modularServices.git-pages.default ];
       git-pages = {
         settings.server = {
           pages = "tcp/:3000";
diff --git a/nixos/tests/holo-daemon-modular.nix b/nixos/tests/holo-daemon-modular.nix
index af32d7e5d472..9506af5edf58 100644
--- a/nixos/tests/holo-daemon-modular.nix
+++ b/nixos/tests/holo-daemon-modular.nix
@@ -5,14 +5,14 @@
 
   nodes = {
     machine =
-      { pkgs, ... }:
+      { config, pkgs, ... }:
       {
         environment.systemPackages = [
           pkgs.holo-daemon
           pkgs.holo-cli
         ];
         system.services.holo-daemon = {
-          imports = [ pkgs.holo-daemon.services.default ];
+          imports = [ config.modularServices.holo-daemon.default ];
         };
         users.users.holo = {
           isSystemUser = true;
diff --git a/nixos/tests/modular-service-etc/test.nix b/nixos/tests/modular-service-etc/test.nix
index 66e682871194..4cd6dd8feb6f 100644
--- a/nixos/tests/modular-service-etc/test.nix
+++ b/nixos/tests/modular-service-etc/test.nix
@@ -4,7 +4,7 @@
 
 # This tests the NixOS modular service integration to make sure `etc` entries
 # are generated correctly for `configData` files.
-{ lib, ... }:
+{ config, lib, ... }:
 {
   _class = "nixosTest";
   name = "modular-service-etc";
@@ -16,7 +16,7 @@
         # Normally the package services.default attribute combines this, but we
         # don't have that, because this is not a production service. Should it be?
         python-http-server = {
-          imports = [ ./python-http-server.nix ];
+          imports = [ config.modularServices.python-http-server.default ];
           python-http-server.package = pkgs.python3;
         };
       in
diff --git a/nixos/tests/php/fpm-modular.nix b/nixos/tests/php/fpm-modular.nix
index 443594673e13..d1bdfa2cf451 100644
--- a/nixos/tests/php/fpm-modular.nix
+++ b/nixos/tests/php/fpm-modular.nix
@@ -35,7 +35,7 @@
       };
 
       system.services.php-fpm = {
-        imports = [ php.services.default ];
+        imports = [ config.modularServices.php.default ];
         php-fpm = {
           package = php;
           settings = {
diff --git a/nixos/tests/snid.nix b/nixos/tests/snid.nix
index 7d87e6282130..cd079d9f76d6 100644
--- a/nixos/tests/snid.nix
+++ b/nixos/tests/snid.nix
@@ -5,10 +5,10 @@
 
   nodes = {
     machine =
-      { pkgs, ... }:
+      { config, ... }:
       {
         system.services.snid = {
-          imports = [ pkgs.snid.services.default ];
+          imports = [ config.modularServices.snid.default ];
           snid = {
             listen = [ "tcp:8443" ];
             mode = "tcp";
diff --git a/nixos/tests/tlshd.nix b/nixos/tests/tlshd.nix
index ee61b3f0bc72..46fb548ead95 100644
--- a/nixos/tests/tlshd.nix
+++ b/nixos/tests/tlshd.nix
@@ -31,10 +31,10 @@ in
 
   nodes = {
     server =
-      { pkgs, ... }:
+      { config, ... }:
       {
         system.services.tlshd = {
-          imports = [ pkgs.ktls-utils.services.default ];
+          imports = [ config.modularServices.ktls-utils.default ];
           tlshd.settings = {
             "authenticate.server" = {
               "x509.certificate" = toString serverCert;
@@ -56,10 +56,10 @@ in
       };
 
     client =
-      { pkgs, ... }:
+      { config, ... }:
       {
         system.services.tlshd = {
-          imports = [ pkgs.ktls-utils.services.default ];
+          imports = [ config.modularServices.ktls-utils.default ];
           tlshd.settings = {
             "authenticate.client" = {
               "x509.certificate" = toString clientCert;
diff --git a/nixos/tests/trailbase/default.nix b/nixos/tests/trailbase/default.nix
index 7b712ef51a41..212c1f068e89 100644
--- a/nixos/tests/trailbase/default.nix
+++ b/nixos/tests/trailbase/default.nix
@@ -5,7 +5,7 @@
 
   nodes = {
     machine =
-      { pkgs, ... }:
+      { config, pkgs, ... }:
       {
         environment.systemPackages = [
           pkgs.curl
@@ -15,7 +15,7 @@
         ];
 
         system.services.trailbase = {
-          imports = [ pkgs.trailbase.services.default ];
+          imports = [ config.modularServices.trailbase.default ];
           trailbase.address = "127.0.0.1:4000";
         };
       };
diff --git a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
index 9a60d6eeda28..4b0c5865ba11 100644
--- a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
+++ b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
@@ -4,7 +4,6 @@
 # Service module
 {
   lib,
-  options,
   config,
   ...
 }:
@@ -44,55 +43,5 @@ in
         "-c"
         (toString configFile)
       ];
-    }
-    // lib.optionalAttrs (options ? systemd) {
-      systemd.service = {
-        after = [ "network.target" ];
-        wants = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Restart = "on-failure";
-
-          #hardening
-          MemoryDenyWriteExecute = true;
-          StateDirectoryMode = 0700;
-          UMask = 077;
-          DynamicUser = true;
-          PrivateUsers = true;
-          PrivateTmp = true;
-          PrivateDevices = true;
-          ProtectSystem = "full";
-          ProtectHome = true;
-          NoNewPrivileges = true;
-          RuntimeDirectoryMode = 755;
-          ProtectHostname = true;
-          ProtectClock = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          RestrictNamespaces = true;
-          LockPersonality = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          RemoveIPC = true;
-          SystemCallArchitectures = "native";
-
-          ProtectProc = "invisible";
-          ProcSubset = "pid";
-
-          SystemCallFilter = [
-            "~@clock"
-            "~@cpu-emulation"
-            "~@debug"
-            "~@module"
-            "~@mount"
-            "~@obsolete"
-            "~@raw-io"
-            "~@reboot"
-            "~@swap"
-          ];
-        };
-      };
     };
 }
diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
index a1a3d8e22fed..82ba334f2a1a 100644
--- a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
+++ b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
@@ -5,7 +5,6 @@
 {
   lib,
   config,
-  options,
   ...
 }:
 let
@@ -44,55 +43,5 @@ in
         "-c"
         (toString configFile)
       ];
-    }
-    // lib.optionalAttrs (options ? systemd) {
-      systemd.service = {
-        after = [ "network.target" ];
-        wants = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Restart = "on-failure";
-
-          #hardening
-          MemoryDenyWriteExecute = true;
-          StateDirectoryMode = 0700;
-          UMask = 077;
-          DynamicUser = true;
-          PrivateUsers = true;
-          PrivateTmp = true;
-          PrivateDevices = true;
-          ProtectSystem = "full";
-          ProtectHome = true;
-          NoNewPrivileges = true;
-          RuntimeDirectoryMode = 755;
-          ProtectHostname = true;
-          ProtectClock = true;
-          ProtectKernelTunables = true;
-          ProtectKernelModules = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          RestrictNamespaces = true;
-          LockPersonality = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          RemoveIPC = true;
-          SystemCallArchitectures = "native";
-
-          ProtectProc = "invisible";
-          ProcSubset = "pid";
-
-          SystemCallFilter = [
-            "~@clock"
-            "~@cpu-emulation"
-            "~@debug"
-            "~@module"
-            "~@mount"
-            "~@obsolete"
-            "~@raw-io"
-            "~@reboot"
-            "~@swap"
-          ];
-        };
-      };
     };
 }
diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix
index 67e2ba60add4..c3dd7416126c 100644
--- a/pkgs/by-name/gh/ghostunnel/service.nix
+++ b/pkgs/by-name/gh/ghostunnel/service.nix
@@ -10,7 +10,6 @@
 }:
 let
   inherit (lib)
-    concatStringsSep
     getExe
     mkDefault
     mkIf
@@ -205,39 +204,5 @@ in
       ++ optional cfg.unsafeTarget "--unsafe-target"
       ++ cfg.extraArguments;
     };
-  }
-  # Refine the service for systemd
-  // lib.optionalAttrs (options ? systemd) (
-    let
-      # Build credential flags with systemd variable substitution
-      credentialFlags = concatStringsSep " " (
-        optional (cfg.keystore != null) "--keystore=\${CREDENTIALS_DIRECTORY}/keystore"
-        ++ optional (cfg.cert != null) "--cert=\${CREDENTIALS_DIRECTORY}/cert"
-        ++ optional (cfg.key != null) "--key=\${CREDENTIALS_DIRECTORY}/key"
-        ++ optional (cfg.cacert != null) "--cacert=\${CREDENTIALS_DIRECTORY}/cacert"
-      );
-    in
-    {
-      # Use mainExecStart to add credential flags with systemd variable substitution
-      systemd.mainExecStart =
-        config.systemd.lib.escapeSystemdExecArgs config.process.argv
-        + lib.optionalString (credentialFlags != "") " ${credentialFlags}";
-
-      systemd.service = {
-        after = [ "network.target" ];
-        wants = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Restart = "always";
-          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-          DynamicUser = true;
-          LoadCredential =
-            optional (cfg.keystore != null) "keystore:${cfg.keystore}"
-            ++ optional (cfg.cert != null) "cert:${cfg.cert}"
-            ++ optional (cfg.key != null) "key:${cfg.key}"
-            ++ optional (cfg.cacert != null) "cacert:${cfg.cacert}";
-        };
-      };
-    }
-  );
+  };
 }
diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
index 61c8b645d0ad..89470c4be3e0 100644
--- a/pkgs/by-name/gi/git-pages/service.nix
+++ b/pkgs/by-name/gi/git-pages/service.nix
@@ -4,7 +4,6 @@
 {
   config,
   lib,
-  options,
   name,
   ...
 }:
@@ -66,51 +65,5 @@ in
     ];
 
     configData."${configFile}".source = settingsFormat.generate configFile cfg.settings;
-  }
-  // lib.optionalAttrs (options ? systemd) {
-    systemd.service = {
-      description = "Forge-agnostic static site server";
-      documentation = [ "https://git-pages.org/running-a-server/" ];
-
-      after = [ "network.target" ];
-      wants = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      restartTriggers = [ config.configData."${configFile}".source ];
-
-      serviceConfig = {
-        Restart = "always";
-
-        StateDirectory = name;
-        WorkingDirectory = "%S/${name}";
-        BindReadOnlyPaths = [ configOutPath ];
-
-        LoadCredential = lib.optional (cfg.secretFile != null) "secrets.toml:${cfg.secretFile}";
-
-        User = name;
-        DynamicUser = true;
-
-        # systemd service hardening
-        ProtectHome = true;
-        MemoryDenyWriteExecute = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        ProtectSystem = "strict";
-        ProtectControlGroups = true;
-        RestrictSUIDSGID = true;
-        RestrictRealtime = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
-        RestrictNamespaces = true;
-        LockPersonality = true;
-        ProtectKernelLogs = true;
-        ProtectKernelTunables = true;
-        ProtectHostname = true;
-        ProtectKernelModules = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = "@system-service";
-      };
-    };
   };
 }
diff --git a/pkgs/by-name/kt/ktls-utils/service.nix b/pkgs/by-name/kt/ktls-utils/service.nix
index c755a004e6fd..c13e8b70f2d7 100644
--- a/pkgs/by-name/kt/ktls-utils/service.nix
+++ b/pkgs/by-name/kt/ktls-utils/service.nix
@@ -5,7 +5,6 @@
 {
   lib,
   config,
-  options,
   ...
 }:
 let
@@ -56,20 +55,5 @@ in
       "--config"
       configFile
     ];
-  }
-  // lib.optionalAttrs (options ? systemd) {
-    systemd.service = {
-      description = "Handshake service for kernel TLS consumers";
-      documentation = [ "man:tlshd(8)" ];
-      unitConfig.DefaultDependencies = false;
-      before = [ "remote-fs-pre.target" ];
-      wantedBy = [ "remote-fs.target" ];
-      serviceConfig = {
-        Restart = "on-failure";
-        DynamicUser = true;
-        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
-        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
-      };
-    };
   };
 }
diff --git a/pkgs/by-name/sn/snid/service.nix b/pkgs/by-name/sn/snid/service.nix
index 5e4d279b87c2..180830ac54e1 100644
--- a/pkgs/by-name/sn/snid/service.nix
+++ b/pkgs/by-name/sn/snid/service.nix
@@ -5,7 +5,6 @@
 {
   lib,
   config,
-  options,
   ...
 }:
 let
@@ -159,17 +158,5 @@ in
       (map (v: { listen = v; }) cfg.listen)
       (map (v: { backend-cidr = v; }) cfg.backendCidrs)
     ];
-  }
-  // lib.optionalAttrs (options ? systemd) {
-    systemd.service = {
-      after = [ "network.target" ];
-      wants = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Restart = "on-failure";
-        DynamicUser = true;
-        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-      };
-    };
   };
 }
diff --git a/pkgs/by-name/tr/trailbase/service.nix b/pkgs/by-name/tr/trailbase/service.nix
index 1eaafc4baa42..b0cac4a6831e 100644
--- a/pkgs/by-name/tr/trailbase/service.nix
+++ b/pkgs/by-name/tr/trailbase/service.nix
@@ -5,7 +5,6 @@
 {
   lib,
   config,
-  options,
   ...
 }:
 let
@@ -63,22 +62,5 @@ in
       cfg.address
     ]
     ++ cfg.extraArgs;
-  }
-  // lib.optionalAttrs (options ? systemd) {
-    systemd.service = {
-      description = "TrailBase";
-      after = [ "network.target" ];
-      wants = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "simple";
-        Restart = "on-failure";
-        DynamicUser = true;
-        StateDirectory = "trailbase";
-        StateDirectoryMode = "0700";
-        WorkingDirectory = "%S/trailbase";
-        UMask = "0077";
-      };
-    };
   };
 }
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6f00169e38f4..ef1c12bfaede 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -32,7 +32,6 @@ let
       common-updater-scripts,
       curl,
       jq,
-      coreutils,
       formats,
 
       version,
@@ -419,7 +418,7 @@ let
             services.default = {
               imports = [
                 (lib.modules.importApply ./service.nix {
-                  inherit formats coreutils;
+                  inherit formats;
                 })
               ];
               php-fpm.package = lib.mkDefault finalAttrs.finalPackage;
diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
index e41aa6ae3f30..0bd8005196f9 100644
--- a/pkgs/development/interpreters/php/service.nix
+++ b/pkgs/development/interpreters/php/service.nix
@@ -1,11 +1,10 @@
 # Tests in: nixos/tests/php/fpm-modular.nix
 
 # Non-module dependencies (importApply)
-{ formats, coreutils }:
+{ formats }:
 
 # Service module
 {
-  options,
   config,
   lib,
   ...
@@ -162,30 +161,6 @@ in
       "-y"
       configFile
     ];
-  }
-  // lib.optionalAttrs (options ? systemd) {
-
-    systemd.service = {
-      after = [ "network.target" ];
-      documentation = [ "man:php-fpm(8)" ];
-
-      serviceConfig = {
-        Type = "notify";
-        ExecReload = "${coreutils}/bin/kill -USR2 $MAINPID";
-        RuntimeDirectory = "php-fpm";
-        RuntimeDirectoryPreserve = true;
-        Restart = "always";
-      };
-    };
-
-  }
-  // lib.optionalAttrs (options ? finit) {
-
-    finit.service = {
-      conditions = [ "service/syslogd/ready" ];
-      reload = "${coreutils}/bin/kill -USR2 $MAINPID";
-      notify = "systemd";
-    };
   };
 
   meta.maintainers = with lib.maintainers; [
