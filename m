From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bosun: drop
Date: Thu, 16 Jul 2026 00:24:05 +0000
Message-ID: <542416.patch.d444c5f0dfab@nixpkgs.nixlore.dev>
In-Reply-To: <542416@nixpkgs.nixlore.dev>
References: <542416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542416/commits/d444c5f0dfab7bff4f07831df37b6c712e953c70
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md        |   2 +
 nixos/modules/module-list.nix               |   1 -
 nixos/modules/rename.nix                    |   4 +
 nixos/modules/services/monitoring/bosun.nix | 155 --------------------
 pkgs/by-name/bo/bosun/package.nix           |  38 -----
 pkgs/top-level/aliases.nix                  |   1 +
 6 files changed, 7 insertions(+), 194 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/bosun.nix
 delete mode 100644 pkgs/by-name/bo/bosun/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index bcc8574addd5..e3d4bbb08d21 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -57,6 +57,8 @@
 
 - `alps` has been rewritten upstream, see [upstream repository](https://github.com/migadu/alps) for documentation.
 
+- `bosun` has been removed as it is no longer maintained upstream. the corresponding monitoring options has been removed.
+
 - `uhttpmock` providing 0.0 ABI was removed. `uhttpmock_1_0` providing 1.0 ABI was renamed to `uhttpmock` and `uhttpmock_1_0` was kept as an alias.
 
 - `nix-serve-ng` (and `haskellPackages.nix-serve-ng`) is now built against Lix instead of CppNix, following upstream which has switched to Lix as its supported Nix implementation.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a1c6cedf8a41..c9d8c206ae26 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1024,7 +1024,6 @@
   ./services/monitoring/below.nix
   ./services/monitoring/beszel-agent.nix
   ./services/monitoring/beszel-hub.nix
-  ./services/monitoring/bosun.nix
   ./services/monitoring/cadvisor.nix
   ./services/monitoring/certspotter.nix
   ./services/monitoring/cockpit.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index aff53c5526ac..b6d79793161d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -150,6 +150,10 @@ in
     ] "The baget module was removed due to the upstream package being unmaintained.")
     (mkRemovedOptionModule [ "services" "beegfs" ] "The BeeGFS module has been removed")
     (mkRemovedOptionModule [ "services" "beegfsEnable" ] "The BeeGFS module has been removed")
+    (mkRemovedOptionModule [
+      "services"
+      "bosun"
+    ] "bosun has been removed as it is no longer maintained upstream.")
     (mkRemovedOptionModule [ "services" "botamusique" ]
       "The botamusique module has been removed. The project was archived upstream in 2024: https://github.com/azlux/botamusique"
     )
diff --git a/nixos/modules/services/monitoring/bosun.nix b/nixos/modules/services/monitoring/bosun.nix
deleted file mode 100644
index 3a1f24fdddc1..000000000000
--- a/nixos/modules/services/monitoring/bosun.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.bosun;
-
-  configFile = pkgs.writeText "bosun.conf" ''
-    ${lib.optionalString (cfg.opentsdbHost != null) "tsdbHost = ${cfg.opentsdbHost}"}
-    ${lib.optionalString (cfg.influxHost != null) "influxHost = ${cfg.influxHost}"}
-    httpListen = ${cfg.listenAddress}
-    stateFile = ${cfg.stateFile}
-    ledisDir = ${cfg.ledisDir}
-    checkFrequency = ${cfg.checkFrequency}
-
-    ${cfg.extraConfig}
-  '';
-
-in
-{
-
-  options = {
-
-    services.bosun = {
-
-      enable = lib.mkEnableOption "bosun";
-
-      package = lib.mkPackageOption pkgs "bosun" { };
-
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "bosun";
-        description = ''
-          User account under which bosun runs.
-        '';
-      };
-
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = "bosun";
-        description = ''
-          Group account under which bosun runs.
-        '';
-      };
-
-      opentsdbHost = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = "localhost:4242";
-        description = ''
-          Host and port of the OpenTSDB database that stores bosun data.
-          To disable opentsdb you can pass null as parameter.
-        '';
-      };
-
-      influxHost = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        default = null;
-        example = "localhost:8086";
-        description = ''
-          Host and port of the influxdb database.
-        '';
-      };
-
-      listenAddress = lib.mkOption {
-        type = lib.types.str;
-        default = ":8070";
-        description = ''
-          The host address and port that bosun's web interface will listen on.
-        '';
-      };
-
-      stateFile = lib.mkOption {
-        type = lib.types.path;
-        default = "/var/lib/bosun/bosun.state";
-        description = ''
-          Path to bosun's state file.
-        '';
-      };
-
-      ledisDir = lib.mkOption {
-        type = lib.types.path;
-        default = "/var/lib/bosun/ledis_data";
-        description = ''
-          Path to bosun's ledis data dir
-        '';
-      };
-
-      checkFrequency = lib.mkOption {
-        type = lib.types.str;
-        default = "5m";
-        description = ''
-          Bosun's check frequency
-        '';
-      };
-
-      extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = ''
-          Extra configuration options for Bosun. You should describe your
-          desired templates, alerts, macros, etc through this configuration
-          option.
-
-          A detailed description of the supported syntax can be found at-spi2-atk
-          <https://bosun.org/configuration.html>
-        '';
-      };
-
-    };
-
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    systemd.services.bosun = {
-      description = "bosun metrics collector (part of Bosun)";
-      wantedBy = [ "multi-user.target" ];
-
-      preStart = ''
-        mkdir -p "$(dirname "${cfg.stateFile}")";
-        touch "${cfg.stateFile}"
-        touch "${cfg.stateFile}.tmp"
-
-        mkdir -p "${cfg.ledisDir}";
-
-        if [ "$(id -u)" = 0 ]; then
-          chown ${cfg.user}:${cfg.group} "${cfg.stateFile}"
-          chown ${cfg.user}:${cfg.group} "${cfg.stateFile}.tmp"
-          chown ${cfg.user}:${cfg.group} "${cfg.ledisDir}"
-        fi
-      '';
-
-      serviceConfig = {
-        PermissionsStartOnly = true;
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = ''
-          ${cfg.package}/bin/bosun -c ${configFile}
-        '';
-      };
-    };
-
-    users.users.bosun = {
-      description = "bosun user";
-      group = "bosun";
-      uid = config.ids.uids.bosun;
-    };
-
-    users.groups.bosun.gid = config.ids.gids.bosun;
-
-  };
-
-}
diff --git a/pkgs/by-name/bo/bosun/package.nix b/pkgs/by-name/bo/bosun/package.nix
deleted file mode 100644
index ce585bf9647f..000000000000
--- a/pkgs/by-name/bo/bosun/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildGoModule,
-}:
-
-buildGoModule {
-  pname = "bosun";
-  version = "unstable-2021-05-13";
-
-  src = fetchFromGitHub {
-    owner = "bosun-monitor";
-    repo = "bosun";
-    rev = "e25bc3e69a1fb2e29d28f13a78ffa71cc0b8cc87";
-    hash = "sha256-YL1RqoryHRWKyUwO9NE8z/gsE195D+vFWR8YpZH+gbw=";
-  };
-
-  vendorHash = "sha256-5mVI5cyuIB+6KHlTpDxSNGU7yBsGQC4IA+iDgvVFVZM=";
-
-  subPackages = [
-    "cmd/bosun"
-    "cmd/scollector"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Time Series Alerting Framework";
-    license = lib.licenses.mit;
-    homepage = "https://bosun.org";
-    maintainers = [ ];
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c2f58bbf9dbd..48631ec27bb7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -414,6 +414,7 @@ mapAliases {
   bob = throw "'bob' has been removed as it is unmaintained upstream and has vulnerable dependencies."; # Added 2025-12-29
   bodyclose = throw "'bodyclose' has been removed because it was broken for an entire release cycle."; # Added 2026-05-31
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
+  bosun = throw "bosun has been removed as upstream stopped maintenance"; # Added 2026-07-16
   botamusique = throw "botamusique has been removed as upstream stopped maintenance"; # Added 2026-06-28
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
