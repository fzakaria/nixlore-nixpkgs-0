From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/geneweb: init module
Date: Thu, 21 May 2026 18:32:45 +0000
Message-ID: <522751.patch.41377bff7b99@nixpkgs.nixlore.dev>
In-Reply-To: <522751@nixpkgs.nixlore.dev>
References: <522751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751/commits/41377bff7b99fc7025ec505df2fb3dae23b55542
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/geneweb.nix   | 359 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/geneweb.nix                       |  64 ++++
 5 files changed, 426 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/geneweb.nix
 create mode 100644 nixos/tests/geneweb.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d53f1f20930..55de7f2e9eea 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `services.geneweb`, a module for [GeneWeb](https://geneweb.org), an open-source genealogy web server.
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6995f3ba1ed2..8a3f8b85ef12 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1656,6 +1656,7 @@
   ./services/web-apps/froide-govplan.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gancio.nix
+  ./services/web-apps/geneweb.nix
   ./services/web-apps/gerrit.nix
   ./services/web-apps/glance.nix
   ./services/web-apps/glitchtip.nix
diff --git a/nixos/modules/services/web-apps/geneweb.nix b/nixos/modules/services/web-apps/geneweb.nix
new file mode 100644
index 000000000000..50217f805053
--- /dev/null
+++ b/nixos/modules/services/web-apps/geneweb.nix
@@ -0,0 +1,359 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.geneweb;
+  inherit (lib)
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    types
+    getExe'
+    optional
+    optionals
+    optionalString
+    flatten
+    escapeShellArg
+    escapeShellArgs
+    mapAttrsToList
+    concatStringsSep
+    literalExpression
+    ;
+
+  defaultGwFile = pkgs.writeText "geneweb.gw" "";
+
+  # Shared systemd hardening for both the server and the init service.
+  #
+  # gwd needs AF_UNIX for syslog (logs-syslog) on top of AF_INET/AF_INET6 for the
+  # listener.
+  #
+  # MemoryDenyWriteExecute is intentionally left out: PCRE2 JIT (via the pcre2
+  # dependency) may allocate W+X memory and trip it. UMask is left at the default
+  # 0022: gwd requires its counter dir (<baseDir>/cnt) to be mode 755, and a
+  # stricter umask makes it create that dir as 700 and abort at startup. The data
+  # stays private through baseDir being 0750 (no traversal for "other").
+  hardening = {
+    NoNewPrivileges = true;
+    ProtectSystem = "strict";
+    ProtectHome = true;
+    PrivateTmp = true;
+    PrivateDevices = true;
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectKernelLogs = true;
+    ProtectControlGroups = true;
+    ProtectClock = true;
+    ProtectHostname = true;
+    ProtectProc = "invisible";
+    RestrictAddressFamilies = [
+      "AF_INET"
+      "AF_INET6"
+      "AF_UNIX"
+    ];
+    RestrictNamespaces = true;
+    RestrictRealtime = true;
+    RestrictSUIDSGID = true;
+    LockPersonality = true;
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [ "@system-service" ];
+    CapabilityBoundingSet = [ ];
+    RemoveIPC = true;
+  };
+in
+{
+  options.services.geneweb = {
+    enable = mkEnableOption "GeneWeb genealogy web server";
+
+    package = mkPackageOption pkgs "geneweb" { };
+
+    user = mkOption {
+      type = types.str;
+      default = "geneweb";
+      description = "User account under which GeneWeb runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "geneweb";
+      description = "Group account under which GeneWeb runs.";
+    };
+
+    baseDir = mkOption {
+      type = types.path;
+      default = "/var/lib/geneweb";
+      description = "Directory where GeneWeb databases are stored.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 2317;
+      description = "TCP port for the HTTP server.";
+    };
+
+    interface = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = "Network interface to bind to.";
+    };
+
+    defaultLang = mkOption {
+      type = types.str;
+      default = "en";
+      description = "Default language for the web interface.";
+    };
+
+    cacheDatabases = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Databases to load in memory before starting the server.";
+    };
+
+    authorizationFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = "Path to authorization file (user:password lines).";
+    };
+
+    wizardPassword = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Password for administrative wizard access. This value ends up
+        world-readable in the Nix store; prefer {option}`wizardPasswordFile`.
+      '';
+    };
+
+    wizardPasswordFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        File holding the wizard password, staged through systemd
+        `LoadCredential` and read at service start. Suitable for sops-nix or
+        agenix. Note: gwd only accepts the password on its command line, so it
+        remains visible in the process list, but it never enters the Nix store.
+      '';
+    };
+
+    friendPassword = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Password for friend access. This value ends up world-readable in the
+        Nix store; prefer {option}`friendPasswordFile`.
+      '';
+    };
+
+    friendPasswordFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        File holding the friend password. See {option}`wizardPasswordFile` for
+        the staging mechanism and caveats.
+      '';
+    };
+
+    verbosity = mkOption {
+      type = types.int;
+      default = 6;
+      description = "Logging detail level (higher = more verbose).";
+    };
+
+    nWorkers = mkOption {
+      type = types.int;
+      default = 20;
+      description = "Number of worker processes.";
+    };
+
+    banThreshold = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "100,60";
+      description = "Ban threshold: max requests, window in seconds.";
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Extra command-line arguments passed to gwd.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open the HTTP port in the firewall.";
+    };
+
+    databases = mkOption {
+      default = { };
+      example = literalExpression ''
+        {
+          family = { };
+          imported = { source = ./tree.gw; };
+        }
+      '';
+      description = ''
+        Databases to create declaratively. The attribute name is the base name
+        (served at `?b=<name>`). An existing base is never modified.
+      '';
+      type = types.attrsOf (
+        types.submodule {
+          options.source = mkOption {
+            type = types.nullOr types.path;
+            default = null;
+            description = ''
+              A `.gw` file to import when creating the base. When null, an empty
+              base is created.
+            '';
+          };
+        }
+      );
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.wizardPassword != null && cfg.wizardPasswordFile != null);
+        message = "services.geneweb: set either wizardPassword or wizardPasswordFile, not both.";
+      }
+      {
+        assertion = !(cfg.friendPassword != null && cfg.friendPasswordFile != null);
+        message = "services.geneweb: set either friendPassword or friendPasswordFile, not both.";
+      }
+    ];
+
+    users.users.${cfg.user} = {
+      inherit (cfg) group;
+      uid = config.ids.uids.${cfg.user} or null;
+      home = cfg.baseDir;
+      isSystemUser = true;
+    };
+
+    users.groups.${cfg.group} = { };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    systemd.tmpfiles.settings."10-geneweb".${cfg.baseDir}.d = {
+      inherit (cfg) user group;
+      mode = "0750";
+    };
+
+    systemd.services.geneweb = {
+      description = "GeneWeb genealogy web server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = hardening // {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.baseDir;
+        ReadWritePaths = [ cfg.baseDir ];
+        LoadCredential =
+          optional (cfg.wizardPasswordFile != null) "wizard-password:${cfg.wizardPasswordFile}"
+          ++ optional (cfg.friendPasswordFile != null) "friend-password:${cfg.friendPasswordFile}";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        AmbientCapabilities = optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+      };
+
+      script =
+        let
+          args = [
+            "--base-dir"
+            cfg.baseDir
+            "--port"
+            (toString cfg.port)
+            "--default-lang"
+            cfg.defaultLang
+            "--verbosity"
+            (toString cfg.verbosity)
+            "--n-workers"
+            (toString cfg.nWorkers)
+          ]
+          ++ optionals (cfg.interface != null) [
+            "--interface"
+            cfg.interface
+          ]
+          ++ optionals (cfg.authorizationFile != null) [
+            "--authorization-file"
+            cfg.authorizationFile
+          ]
+          ++ optionals (cfg.wizardPassword != null) [
+            "--wizard-password"
+            cfg.wizardPassword
+          ]
+          ++ optionals (cfg.friendPassword != null) [
+            "--friend-password"
+            cfg.friendPassword
+          ]
+          ++ optionals (cfg.banThreshold != null) [
+            "--ban-threshold"
+            cfg.banThreshold
+          ]
+          ++ flatten (
+            map (db: [
+              "--cache-database"
+              db
+            ]) cfg.cacheDatabases
+          )
+          ++ cfg.extraArgs;
+
+          credentialArgs =
+            optionalString (
+              cfg.wizardPasswordFile != null
+            ) " --wizard-password \"$(cat \"$CREDENTIALS_DIRECTORY/wizard-password\")\""
+            + optionalString (
+              cfg.friendPasswordFile != null
+            ) " --friend-password \"$(cat \"$CREDENTIALS_DIRECTORY/friend-password\")\"";
+        in
+        ''
+          exec ${getExe' cfg.package "gwd"} ${escapeShellArgs args}${credentialArgs}
+        '';
+    };
+
+    systemd.services.geneweb-init = mkIf (cfg.databases != { }) {
+      description = "Create declarative GeneWeb databases";
+      before = [ "geneweb.service" ];
+      requiredBy = [ "geneweb.service" ];
+      after = [ "systemd-tmpfiles-setup.service" ];
+
+      serviceConfig = hardening // {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.baseDir;
+        ReadWritePaths = [ cfg.baseDir ];
+      };
+
+      script =
+        let
+          # gwc looks up particles.txt relative to its own binary, which does
+          # not match the dune-site install layout; point it at the real file.
+          particlesFile = "${cfg.package}/share/geneweb/hd/etc/particles.txt";
+        in
+        concatStringsSep "\n" (
+          mapAttrsToList (
+            name: db:
+            let
+              source = if db.source != null then db.source else defaultGwFile;
+            in
+            ''
+              if [ ! -e ${escapeShellArg "${cfg.baseDir}/${name}.gwb"} ]; then
+                ${getExe' cfg.package "gwc"} -bd ${escapeShellArg cfg.baseDir} -o ${escapeShellArg name} -particles ${escapeShellArg particlesFile} ${escapeShellArg source}
+              fi
+            ''
+          ) cfg.databases
+        );
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3475d14e7f26..83c6d3a773b0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -639,6 +639,7 @@ in
   };
   gatus = runTest ./gatus.nix;
   gemstash = import ./gemstash.nix { inherit pkgs runTest; };
+  geneweb = runTest ./geneweb.nix;
   geoclue2 = runTest ./geoclue2.nix;
   geoserver = runTest ./geoserver.nix;
   gerrit = runTest ./gerrit.nix;
diff --git a/nixos/tests/geneweb.nix b/nixos/tests/geneweb.nix
new file mode 100644
index 000000000000..787207b61ed6
--- /dev/null
+++ b/nixos/tests/geneweb.nix
@@ -0,0 +1,64 @@
+{ lib, ... }:
+let
+  port = 2318;
+  wizardPass = "s3cret-wizard";
+  friendPass = "s3cret-friend";
+in
+{
+  name = "geneweb";
+  meta.maintainers = [ lib.maintainers.darkone ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.geneweb = {
+        enable = true;
+        inherit port;
+        openFirewall = true;
+        wizardPasswordFile = pkgs.writeText "geneweb-wizard-pw" wizardPass;
+        friendPasswordFile = pkgs.writeText "geneweb-friend-pw" friendPass;
+        databases = {
+          emptybase = { };
+          imported.source = pkgs.writeText "geneweb-sample.gw" ''
+            encoding: utf-8
+
+            fam Smith John + Martin Mary
+            beg
+            - h Paul
+            end
+          '';
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("geneweb-init.service")
+    machine.wait_for_unit("geneweb.service")
+    machine.wait_for_open_port(${toString port})
+
+    with subtest("HTTP server serves both declarative databases"):
+        machine.succeed("curl -sS -f http://localhost:${toString port}")
+        machine.succeed("curl -sS -f 'http://localhost:${toString port}?b=emptybase'")
+        machine.succeed("curl -sS -f 'http://localhost:${toString port}?b=imported'")
+
+    with subtest("declarative databases were created on disk"):
+        machine.succeed("test -d /var/lib/geneweb/emptybase.gwb")
+        machine.succeed("test -d /var/lib/geneweb/imported.gwb")
+
+    with subtest("openFirewall opens the configured port"):
+        machine.succeed(
+            "iptables -S | grep -q ${toString port} || nft list ruleset | grep -q ${toString port}"
+        )
+
+    with subtest("password files are loaded as credentials and handed to gwd"):
+        machine.succeed("ps -ww -C gwd -o args= | grep -- ${wizardPass}")
+        machine.succeed("ps -ww -C gwd -o args= | grep -- ${friendPass}")
+
+    with subtest("re-running geneweb-init never overwrites an existing base"):
+        before = machine.succeed("stat -c %Y /var/lib/geneweb/imported.gwb").strip()
+        machine.succeed("systemctl restart geneweb-init.service")
+        machine.wait_for_unit("geneweb-init.service")
+        after = machine.succeed("stat -c %Y /var/lib/geneweb/imported.gwb").strip()
+        assert before == after, "imported.gwb was modified by re-running geneweb-init"
+  '';
+}
