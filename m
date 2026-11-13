From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/manyfold: init module
Date: Fri, 13 Nov 2026 13:08:36 +0000
Message-ID: <587670.patch.f5ddc93cb8f4@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/f5ddc93cb8f4255348dc92a4b753634b3c7c6690
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/manyfold.nix | 118 +++++++++++++++++++
 nixos/tests/all-tests.nix                    |   1 +
 nixos/tests/web-apps/manyfold.nix            |  37 ++++++
 pkgs/by-name/ma/manyfold/package.nix         |   5 +
 5 files changed, 162 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/manyfold.nix
 create mode 100644 nixos/tests/web-apps/manyfold.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..1c4f726124e8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1809,6 +1809,7 @@
   ./services/web-apps/loops-server.nix
   ./services/web-apps/lubelogger.nix
   ./services/web-apps/mainsail.nix
+  ./services/web-apps/manyfold.nix
   ./services/web-apps/mastodon.nix
   ./services/web-apps/matomo.nix
   ./services/web-apps/mattermost.nix
diff --git a/nixos/modules/services/web-apps/manyfold.nix b/nixos/modules/services/web-apps/manyfold.nix
new file mode 100644
index 000000000000..eca7118454f1
--- /dev/null
+++ b/nixos/modules/services/web-apps/manyfold.nix
@@ -0,0 +1,118 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.manyfold;
+in
+{
+  meta.maintainers = with lib.maintainers; [ prince213 ];
+
+  options.services.manyfold = {
+    enable = lib.mkEnableOption "Manyfold, an ActivityPub-powered tool for storing and sharing 3D models";
+    package = lib.mkPackageOption pkgs "manyfold" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "manyfold";
+      description = "The user to run Manyfold under.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "manyfold";
+      description = "The group to run Manyfold under.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3214;
+      description = "The port where Manyfold is accessible.";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.str;
+        options = { };
+      };
+      default = { };
+      description = ''
+        Configuration for Manyfold, will be passed as environment variables.
+        See <https://manyfold.app/sysadmin/configuration.html>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.manyfold = {
+      description = "Manyfold";
+      after = [ "redis-manyfold.service" ];
+
+      serviceConfig = {
+        Type = "exec";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "manyfold";
+        WorkingDirectory = "/var/lib/manyfold";
+        ExecStart = "${lib.getExe pkgs.goreman} -b ${toString cfg.port} start";
+        Restart = "always";
+        NoNewPrivileges = true;
+      };
+
+      preStart = ''
+        ${lib.getExe pkgs.rsync} -a --chmod=u+w --exclude node_modules ${cfg.package}/lib/manyfold/ .
+        ln -sf ${cfg.package}/lib/manyfold/node_modules .
+
+        bundle exec rails db:prepare:with_data
+        bundle exec rake db:chown
+        bundle exec rake tmp:cache:clear
+      '';
+
+      path = [
+        pkgs.file
+        cfg.package
+      ];
+
+      environment = {
+        # dynamically loaded by ruby gems
+        LD_LIBRARY_PATH = lib.makeLibraryPath [
+          pkgs.assimp
+          pkgs.libarchive
+        ];
+        RACK_ENV = "production";
+        RAILS_ENV = "production";
+        NODE_ENV = "production";
+        RAILS_SERVE_STATIC_FILES = "true";
+        AWS_RESPONSE_CHECKSUM_VALIDATION = "when_required";
+        AWS_REQUEST_CHECKSUM_CALCULATION = "when_required";
+        RAILS_LOG_TO_STDOUT = "true";
+        RAILS_PORT = toString cfg.port;
+        REDIS_URL = lib.mkDefault (
+          if config.services.redis.servers.manyfold.port != 0 then
+            "redis://127.0.0.1:${toString config.services.redis.servers.manyfold.port}/0"
+          else
+            "unix://${config.services.redis.servers.manyfold.unixSocket}"
+        );
+      }
+      // cfg.settings;
+
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    users = {
+      groups.${cfg.group} = { };
+      users.${cfg.user} = {
+        inherit (cfg) group;
+        isSystemUser = true;
+        extraGroups = lib.optional (config.services.redis.servers.manyfold.port == 0) config.services.redis.servers.manyfold.group;
+      };
+    };
+
+    services.redis.servers.manyfold = {
+      enable = true;
+      port = lib.mkDefault 6379;
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 481e356ce582..13f8a6cb610f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1104,6 +1104,7 @@ in
   man = runTest ./man.nix;
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = runTest ./marytts.nix;
+  manyfold = runTest ./web-apps/manyfold.nix;
   mastodon = recurseIntoAttrs (handleTest ./web-apps/mastodon { inherit handleTestOn; });
   mate = runTest ./mate.nix;
   mate-wayland = runTest ./mate-wayland.nix;
diff --git a/nixos/tests/web-apps/manyfold.nix b/nixos/tests/web-apps/manyfold.nix
new file mode 100644
index 000000000000..3332801b28fb
--- /dev/null
+++ b/nixos/tests/web-apps/manyfold.nix
@@ -0,0 +1,37 @@
+{ lib, ... }:
+
+{
+  name = "manyfold";
+  meta.maintainers = with lib.maintainers; [ prince213 ];
+
+  nodes = {
+    machine =
+      { ... }:
+      {
+        virtualisation.memorySize = 2048;
+
+        services.manyfold = {
+          enable = true;
+          settings = {
+            SECRET_KEY_BASE = "0123456789abcdef0123456789abcdef";
+            DATABASE_ADAPTER = "sqlite3";
+            DATABASE_NAME = "/var/lib/manyfold/manyfold.sqlite3";
+          };
+        };
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      port = toString nodes.machine.services.manyfold.port;
+    in
+    ''
+      start_all()
+
+      machine.wait_for_unit("default.target")
+      machine.wait_for_unit("manyfold.service")
+      machine.wait_for_open_port(${port})
+      machine.succeed("curl -fsS http://localhost:${port}")
+    '';
+}
diff --git a/pkgs/by-name/ma/manyfold/package.nix b/pkgs/by-name/ma/manyfold/package.nix
index 6e286108b36e..e00078a12876 100644
--- a/pkgs/by-name/ma/manyfold/package.nix
+++ b/pkgs/by-name/ma/manyfold/package.nix
@@ -10,6 +10,7 @@
   stdenvNoCC,
   writeTextDir,
   yarn-berry_3,
+  nixosTests,
 }:
 let
   yarn-berry = yarn-berry_3;
@@ -101,6 +102,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) manyfold;
+  };
+
   meta = {
     description = "ActivityPub-powered tool for storing and sharing 3d models";
     homepage = "https://manyfold.app/";
