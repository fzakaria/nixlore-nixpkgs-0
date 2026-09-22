From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dufs: add module
Date: Tue, 22 Sep 2026 01:28:27 +0000
Message-ID: <565692.patch.5729872e07bf@nixpkgs.nixlore.dev>
In-Reply-To: <565692@nixpkgs.nixlore.dev>
References: <565692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565692/commits/5729872e07bf0b0f6f66e3e3721222e0cdea1806
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kiro CLI (gpt-5.6-sol)
Assisted-by: Kiro CLI (claude-opus-5)
---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/network-filesystems/dufs.nix     | 171 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/dufs.nix                          | 116 ++++++++++++
 pkgs/by-name/du/dufs/package.nix              |   3 +
 6 files changed, 295 insertions(+)
 create mode 100644 nixos/modules/services/network-filesystems/dufs.nix
 create mode 100644 nixos/tests/dufs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 35cd86eba702..903a72c516b9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,9 @@
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
 
+- [dufs](https://github.com/sigoden/dufs), a file server with WebDAV support,
+  is available through [services.dufs](#opt-services.dufs.enable).
+
 - [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
 
 - [compsize](https://github.com/kilobyte/compsize), setcap wrapper for `compsize` package, a cli utility to to inspect compression type/ratio on BTRFS filesystems. Available as [programs.compsize](#opt-programs.compsize.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..f032297fb458 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1137,6 +1137,7 @@
   ./services/network-filesystems/davfs2.nix
   ./services/network-filesystems/diod.nix
   ./services/network-filesystems/drbd.nix
+  ./services/network-filesystems/dufs.nix
   ./services/network-filesystems/glusterfs.nix
   ./services/network-filesystems/ipfs-cluster.nix
   ./services/network-filesystems/kbfs.nix
diff --git a/nixos/modules/services/network-filesystems/dufs.nix b/nixos/modules/services/network-filesystems/dufs.nix
new file mode 100644
index 000000000000..1ab65b323a08
--- /dev/null
+++ b/nixos/modules/services/network-filesystems/dufs.nix
@@ -0,0 +1,171 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.dufs;
+  format = pkgs.formats.yaml { };
+  reservedSettings = {
+    bind = "bindAddresses";
+    port = "port";
+    "serve-path" = "servePath";
+  };
+  configFile = format.generate "dufs.yaml" (
+    cfg.settings
+    // {
+      bind = cfg.bindAddresses;
+      inherit (cfg) port;
+      "serve-path" = cfg.servePath;
+    }
+  );
+in
+{
+  options.services.dufs = {
+    enable = lib.mkEnableOption "dufs file server";
+
+    package = lib.mkPackageOption pkgs "dufs" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "dufs";
+      description = "User account under which dufs runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "dufs";
+      description = "Group under which dufs runs.";
+    };
+
+    servePath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/dufs";
+      description = ''
+        Path served by dufs. The default path `/var/lib/dufs` is created
+        automatically. Any other path must already exist and be accessible to
+        the configured user and group.
+      '';
+    };
+
+    bindAddresses = lib.mkOption {
+      type = lib.types.nonEmptyListOf lib.types.str;
+      default = [ "127.0.0.1" ];
+      example = [
+        "127.0.0.1"
+        "::1"
+      ];
+      description = "IP addresses on which dufs listens.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5000;
+      description = "TCP port on which dufs listens.";
+    };
+
+    openFirewall = lib.mkEnableOption "opening the dufs TCP port in the firewall";
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/dufs.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`. Use
+        `DUFS_AUTH` in this file to keep authentication credentials out of the
+        world-readable Nix store.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = format.type;
+      default = { };
+      example = {
+        allow-upload = true;
+        allow-delete = true;
+        compress = "low";
+        hidden = [ "*.tmp" ];
+      };
+      description = ''
+        Settings written to the dufs YAML configuration file. See the
+        [dufs configuration documentation](https://github.com/sigoden/dufs#configuration-file)
+        for available values. Configure `serve-path`, `bind`, and `port` with
+        their dedicated NixOS options instead.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = lib.mapAttrsToList (setting: option: {
+      assertion = !(builtins.hasAttr setting cfg.settings);
+      message = "services.dufs.settings.${setting} is managed by services.dufs.${option}.";
+    }) reservedSettings;
+
+    warnings = lib.optional (cfg.settings ? auth) ''
+      services.dufs.settings.auth may expose credentials in the world-readable
+      Nix store. Use services.dufs.environmentFile with DUFS_AUTH instead.
+    '';
+
+    users.users = lib.mkIf (cfg.user == "dufs") {
+      dufs = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "dufs") {
+      dufs = { };
+    };
+
+    systemd.services.dufs = {
+      description = "dufs file server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe cfg.package)
+          "--config"
+          configFile
+        ];
+        Restart = "on-failure";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        StateDirectory = lib.mkIf (cfg.servePath == "/var/lib/dufs") "dufs";
+        StateDirectoryMode = lib.mkIf (cfg.servePath == "/var/lib/dufs") "0750";
+        ReadWritePaths = [ cfg.servePath ];
+        UMask = "0077";
+        NoNewPrivileges = true;
+        AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = if cfg.port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = [ lib.maintainers.font44 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..16b1dca4b86d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -590,6 +590,7 @@ in
   druid = handleTestOn [ "x86_64-linux" ] ./druid { };
   drupal = runTest ./drupal.nix;
   dublin-traceroute = runTest ./dublin-traceroute.nix;
+  dufs = runTest ./dufs.nix;
   duplicity = runTest ./duplicity.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
   e57inspector = import ./e57inspector.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/dufs.nix b/nixos/tests/dufs.nix
new file mode 100644
index 000000000000..c6ff24afca47
--- /dev/null
+++ b/nixos/tests/dufs.nix
@@ -0,0 +1,116 @@
+{ lib, pkgs, ... }:
+{
+  name = "dufs";
+
+  meta.maintainers = [ lib.maintainers.font44 ];
+
+  nodes = {
+    safe = {
+      services.dufs.enable = true;
+      environment.systemPackages = [
+        pkgs.curl
+        pkgs.iproute2
+      ];
+    };
+
+    authenticated = {
+      services.dufs = {
+        enable = true;
+        bindAddresses = [ "0.0.0.0" ];
+        port = 80;
+        openFirewall = true;
+        environmentFile = "/run/dufs-auth.env";
+        settings = {
+          allow-upload = true;
+          allow-delete = true;
+        };
+      };
+
+      systemd.tmpfiles.settings."10-dufs-test"."/run/dufs-auth.env".f = {
+        mode = "0600";
+        user = "dufs";
+        group = "dufs";
+        argument = "DUFS_AUTH=reader:reader-pass@/:ro|writer:writer-pass@/:rw";
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    safe.wait_for_unit("dufs.service")
+    safe.wait_for_open_port(5000)
+    authenticated.wait_for_unit("dufs.service")
+    authenticated.wait_for_open_port(80)
+
+    assert safe.succeed("curl -fsS http://127.0.0.1:5000/__dufs__/health") == '{"status":"OK"}'
+    safe.succeed("printf safe-default > /var/lib/dufs/readable.txt && chown dufs:dufs /var/lib/dufs/readable.txt && chmod 600 /var/lib/dufs/readable.txt")
+    assert safe.succeed("curl -fsS http://127.0.0.1:5000/readable.txt") == "safe-default"
+    safe.fail("curl -fsS -X PUT --data blocked http://127.0.0.1:5000/blocked.txt")
+    safe.fail("curl -fsS -X DELETE http://127.0.0.1:5000/readable.txt")
+    authenticated.fail("curl -fsS --connect-timeout 2 http://safe:5000/__dufs__/health")
+    safe.succeed("ss -H -ltn 'sport = :5000' | grep -F '127.0.0.1:5000'")
+    safe.succeed("test \"$(stat -c %U:%G:%a /var/lib/dufs)\" = dufs:dufs:750")
+    safe.succeed(
+      "test \"$(systemctl show -P User dufs.service)\" = dufs"
+      " && test \"$(systemctl show -P Group dufs.service)\" = dufs"
+      " && test \"$(systemctl show -P UMask dufs.service)\" = 0077"
+      " && test \"$(systemctl show -P StateDirectory dufs.service)\" = dufs"
+      " && test \"$(systemctl show -P NoNewPrivileges dufs.service)\" = yes"
+      " && test \"$(systemctl show -P PrivateDevices dufs.service)\" = yes"
+      " && test \"$(systemctl show -P PrivateTmp dufs.service)\" = yes"
+      " && test \"$(systemctl show -P ProtectSystem dufs.service)\" = strict"
+      " && test \"$(systemctl show -P MemoryDenyWriteExecute dufs.service)\" = yes"
+      " && test -z \"$(systemctl show -P CapabilityBoundingSet dufs.service)\""
+      " && for family in AF_UNIX AF_INET AF_INET6 AF_NETLINK; do systemctl show -P RestrictAddressFamilies dufs.service | grep -qw \"$family\"; done"
+    )
+
+    authenticated.succeed(
+      "systemctl show -P AmbientCapabilities dufs.service | grep -Fxiq cap_net_bind_service"
+      " && systemctl show -P CapabilityBoundingSet dufs.service | grep -Fxiq cap_net_bind_service"
+    )
+    assert safe.succeed("curl -fsS http://authenticated:80/__dufs__/health") == '{"status":"OK"}'
+    assert safe.succeed("curl -sS -o /dev/null -w '%{http_code}' http://authenticated:80/") == "401"
+    assert safe.succeed("curl -sS -o /dev/null -w '%{http_code}' -u reader:wrong http://authenticated:80/") == "401"
+
+    safe.succeed("curl -fsS -u writer:writer-pass -X MKCOL http://authenticated:80/webdav")
+    safe.succeed("curl -fsS -u writer:writer-pass -X PUT --data-binary webdav-payload http://authenticated:80/webdav/payload.txt")
+    assert safe.succeed("curl -fsS -u reader:reader-pass http://authenticated:80/webdav/payload.txt") == "webdav-payload"
+    assert safe.succeed("curl -sS -o /run/propfind.xml -w '%{http_code}' -u reader:reader-pass -X PROPFIND -H 'Depth: 1' http://authenticated:80/webdav") == "207"
+    safe.succeed("grep -F payload.txt /run/propfind.xml")
+
+    safe.fail("curl -fsS -u reader:reader-pass -X MKCOL http://authenticated:80/reader-denied")
+    safe.fail("curl -fsS -u reader:reader-pass -X PUT --data denied http://authenticated:80/webdav/reader.txt")
+    safe.fail("curl -fsS -u reader:reader-pass -X MOVE -H 'Destination: http://authenticated:80/webdav/reader-moved.txt' http://authenticated:80/webdav/payload.txt")
+    safe.fail("curl -fsS -u reader:reader-pass -X DELETE http://authenticated:80/webdav/payload.txt")
+
+    authenticated.succeed("test \"$(stat -c %U:%G:%a /var/lib/dufs/webdav/payload.txt)\" = dufs:dufs:600")
+    authenticated.succeed("systemctl restart dufs.service")
+    authenticated.wait_for_unit("dufs.service")
+    authenticated.wait_for_open_port(80)
+    assert safe.succeed("curl -fsS -u reader:reader-pass http://authenticated:80/webdav/payload.txt") == "webdav-payload"
+
+    authenticated.succeed("grep -F 'DUFS_AUTH=reader:reader-pass@/:ro|writer:writer-pass@/:rw' /run/dufs-auth.env")
+    authenticated.fail("systemctl show -P ExecStart dufs.service | grep -F writer-pass")
+    authenticated.fail("systemctl cat dufs.service | grep -F writer-pass")
+    authenticated.fail("journalctl -u dufs.service | grep -F writer-pass")
+    authenticated.succeed(
+      "config_file=$(systemctl show -P ExecStart dufs.service | grep -o '/nix/store/[^ ;]*-dufs.yaml' | head -n1)"
+      " && test -n \"$config_file\""
+      " && test -f \"$config_file\""
+      " && grep -F 'allow-upload: true' \"$config_file\""
+      " && ! grep -F writer-pass \"$config_file\""
+    )
+
+    safe.succeed("curl -fsS -u writer:writer-pass -X MOVE -H 'Destination: http://authenticated:80/webdav/moved.txt' http://authenticated:80/webdav/payload.txt")
+    safe.fail("curl -fsS -u reader:reader-pass http://authenticated:80/webdav/payload.txt")
+    assert safe.succeed("curl -fsS -u reader:reader-pass http://authenticated:80/webdav/moved.txt") == "webdav-payload"
+    assert safe.succeed("curl -sS -o /run/propfind-moved.xml -w '%{http_code}' -u reader:reader-pass -X PROPFIND -H 'Depth: 1' http://authenticated:80/webdav") == "207"
+    safe.succeed("grep -F moved.txt /run/propfind-moved.xml")
+    safe.succeed("curl -fsS -u writer:writer-pass -X DELETE http://authenticated:80/webdav/moved.txt")
+    safe.succeed("curl -fsS -u writer:writer-pass -X DELETE http://authenticated:80/webdav")
+    safe.fail("curl -fsS -u reader:reader-pass http://authenticated:80/webdav/moved.txt")
+  '';
+}
diff --git a/pkgs/by-name/du/dufs/package.nix b/pkgs/by-name/du/dufs/package.nix
index bec0a0a62b08..e5328d19f7a9 100644
--- a/pkgs/by-name/du/dufs/package.nix
+++ b/pkgs/by-name/du/dufs/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  nixosTests,
   stdenv,
   cacert,
 }:
@@ -40,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/dufs --completions zsh)
   '';
 
+  passthru.tests = { inherit (nixosTests) dufs; };
+
   meta = {
     description = "File server that supports static serving, uploading, searching, accessing control, webdav";
     mainProgram = "dufs";
