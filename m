From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tvheadend: reintroduce module
Date: Mon, 02 Mar 2026 08:50:16 +0000
Message-ID: <495752.patch.eba34aca09bd@nixpkgs.nixlore.dev>
In-Reply-To: <495752@nixpkgs.nixlore.dev>
References: <495752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495752/commits/eba34aca09bde96e6bea74d10f5d414ee28ff957
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (openai/gpt-5.2)
Assisted-by: pi (openai-codex/gpt-6.2-astra)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/rename.nix                      |   3 -
 .../modules/services/networking/tvheadend.nix | 165 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/tvheadend.nix                     |  30 ++++
 pkgs/by-name/tv/tvheadend/package.nix         |   3 +
 7 files changed, 201 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/networking/tvheadend.nix
 create mode 100644 nixos/tests/tvheadend.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 9f51955a14f9..9778ed76de78 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [Tvheadend](https://tvheadend.org), a TV streaming server and digital video recorder, is available again as [services.tvheadend](#opt-services.tvheadend.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..cd1f62f32af5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1512,6 +1512,7 @@
   ./services/networking/tox-node.nix
   ./services/networking/toxvpn.nix
   ./services/networking/trickster.nix
+  ./services/networking/tvheadend.nix
   ./services/networking/twingate.nix
   ./services/networking/ucarp.nix
   ./services/networking/udp-over-tcp.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index ad8505bf351f..c5b822385f58 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -397,9 +397,6 @@ in
     (mkRemovedOptionModule [ "services" "sourcehut" ] ''
       The sourcehut packages and the corresponding module have been removed due to being broken and unmaintained.
     '')
-    (mkRemovedOptionModule [ "services" "tvheadend" ]
-      "The tvheadend package and the corresponding module have been removed as nobody was willing to maintain them and they were stuck on an unmaintained version that required FFmpeg 4; please see https://github.com/NixOS/nixpkgs/pull/332259 if you are interested in maintaining a newer version."
-    )
     (mkRemovedOptionModule [ "services" "unifi-video" ]
       "The unifi-video package and the corresponding module have been removed as the software has been unsupported since 2021 and requires a MongoDB version that has reached end of life."
     )
diff --git a/nixos/modules/services/networking/tvheadend.nix b/nixos/modules/services/networking/tvheadend.nix
new file mode 100644
index 000000000000..a90e5fe7306c
--- /dev/null
+++ b/nixos/modules/services/networking/tvheadend.nix
@@ -0,0 +1,165 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.tvheadend;
+in
+{
+  options.services.tvheadend = {
+    enable = lib.mkEnableOption "Tvheadend TV streaming server";
+
+    package = lib.mkPackageOption pkgs "tvheadend" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "tvheadend";
+      description = "User account under which Tvheadend runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "tvheadend";
+      description = "Group under which Tvheadend runs.";
+    };
+
+    extraGroups = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ "video" ];
+      example = [
+        "video"
+        "dvb"
+      ];
+      description = "Additional groups for the systemd service.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/tvheadend";
+      description = "Directory where Tvheadend stores its configuration and data.";
+    };
+
+    httpPort = lib.mkOption {
+      type = lib.types.port;
+      default = 9981;
+      description = "Port to bind HTTP to.";
+    };
+
+    htspPort = lib.mkOption {
+      type = lib.types.port;
+      default = 9982;
+      description = "Port to bind HTSP to.";
+    };
+
+    ipv6 = lib.mkOption {
+      type = lib.types.bool;
+      default = config.networking.enableIPv6;
+      defaultText = lib.literalExpression "config.networking.enableIPv6";
+      description = "Whether to listen on IPv6 as well as IPv4.";
+    };
+
+    bindAddr = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "127.0.0.1";
+      description = "Bind address for HTTP and HTSP.";
+    };
+
+    openFirewall = lib.mkEnableOption "opening Tvheadend TCP ports in the firewall";
+
+    firstRun = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to pass `--firstrun` on startup.
+
+        If no access rules exist, Tvheadend creates a rule granting anonymous
+        administrator access. Set {option}`services.tvheadend.bindAddr` to
+        `127.0.0.1` during setup. Replace the anonymous rule before exposing
+        the service; disabling this option does not remove the rule.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "Additional command line arguments passed to tvheadend.";
+      example = [
+        "--debug"
+        "dvr"
+      ];
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+      cfg.httpPort
+      cfg.htspPort
+    ];
+
+    users.users = lib.mkIf (cfg.user == "tvheadend") {
+      tvheadend = {
+        description = "Tvheadend service user";
+        isSystemUser = true;
+        group = cfg.group;
+        inherit (cfg) extraGroups;
+        home = cfg.dataDir;
+        createHome = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "tvheadend") {
+      tvheadend = { };
+    };
+
+    systemd.tmpfiles.settings.tvheadend = {
+      "${cfg.dataDir}"."d" = {
+        mode = "0750";
+        inherit (cfg) user group;
+      };
+    };
+
+    systemd.services.tvheadend = {
+      description = "Tvheadend TV streaming server";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        SupplementaryGroups = lib.mkIf (cfg.user != "tvheadend") cfg.extraGroups;
+        WorkingDirectory = cfg.dataDir;
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "--config"
+            (toString cfg.dataDir)
+            "--http_port"
+            (toString cfg.httpPort)
+            "--htsp_port"
+            (toString cfg.htspPort)
+          ]
+          ++ lib.optionals (cfg.bindAddr != null) [
+            "--bindaddr"
+            cfg.bindAddr
+          ]
+          ++ lib.optionals cfg.ipv6 [ "--ipv6" ]
+          ++ lib.optionals cfg.firstRun [ "--firstrun" ]
+          ++ cfg.extraArgs
+        );
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ juaningan ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76c5ae0e6fc3..d39c984713bf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1945,6 +1945,7 @@ in
   turn-rs = runTest ./turn-rs.nix;
   tusd = runTest ./tusd/default.nix;
   tuxguitar = runTest ./tuxguitar.nix;
+  tvheadend = runTest ./tvheadend.nix;
   twingate = runTest ./twingate.nix;
   txredisapi = runTest ./txredisapi.nix;
   typesense = runTest ./typesense.nix;
diff --git a/nixos/tests/tvheadend.nix b/nixos/tests/tvheadend.nix
new file mode 100644
index 000000000000..1cef9cfc9c82
--- /dev/null
+++ b/nixos/tests/tvheadend.nix
@@ -0,0 +1,30 @@
+{ lib, ... }:
+
+{
+  name = "tvheadend";
+  meta.maintainers = with lib.maintainers; [ juaningan ];
+
+  nodes.machine = {
+    services.tvheadend = {
+      enable = true;
+      extraGroups = [ "tuners" ];
+    };
+    users.groups.tuners = { };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("tvheadend.service")
+    for host in ("127.0.0.1", "::1"):
+        machine.wait_for_open_port(9981, host)
+        machine.wait_for_open_port(9982, host)
+
+    # Enabling the service must not grant anonymous admin access.
+    status = machine.succeed("curl -sS -o /dev/null -w '%{http_code}' http://localhost:9981/api/config/load")
+    assert status in ("401", "403"), status
+
+    pid = machine.succeed("systemctl show -p MainPID --value tvheadend.service").strip()
+    groups = machine.succeed(f"grep '^Groups:' /proc/{pid}/status").split()[1:]
+    tuners_gid = machine.succeed("getent group tuners").split(":")[2]
+    assert tuners_gid in groups, groups
+  '';
+}
diff --git a/pkgs/by-name/tv/tvheadend/package.nix b/pkgs/by-name/tv/tvheadend/package.nix
index 6932e2ac74ea..ee34193adce1 100644
--- a/pkgs/by-name/tv/tvheadend/package.nix
+++ b/pkgs/by-name/tv/tvheadend/package.nix
@@ -29,6 +29,7 @@
   x264,
   x265,
   zlib,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -140,6 +141,8 @@ stdenv.mkDerivation (finalAttrs: {
     "$out/bin/tvhmeta" --list-grabber-capabilities | jq -e 'has("tv_meta_tmdb") and has("tv_meta_tvdb")'
   '';
 
+  passthru.tests = { inherit (nixosTests) tvheadend; };
+
   meta = {
     description = "TV streaming server and digital video recorder";
     homepage = "https://tvheadend.org";
