From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sickbeard: rename module to sickgear
Date: Mon, 20 Oct 2025 03:27:16 +0000
Message-ID: <453697.patch.e72181acdd4a@nixpkgs.nixlore.dev>
In-Reply-To: <453697@nixpkgs.nixlore.dev>
References: <453697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453697/commits/e72181acdd4affa8fd21be164f151f9a4c447931
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `pkgs.sickbeard` and `pkgs.sickrage` has been dropped from nixpkgs
for a while now, and the only remaining fork seems to be `pkgs.sickgear`
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/misc/ids.nix                    |   4 +-
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/misc/sickbeard.nix     |  94 ----------------
 nixos/modules/services/misc/sickgear.nix      | 102 ++++++++++++++++++
 5 files changed, 107 insertions(+), 97 deletions(-)
 delete mode 100644 nixos/modules/services/misc/sickbeard.nix
 create mode 100644 nixos/modules/services/misc/sickgear.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b606087ef9b4..21b527e8d6ad 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -205,6 +205,8 @@
 
 - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
 
+- `services.sickbeard` has been renamed to `services.sickgear`. For basic usage of the module, this change should be completely transparent, but if you are directly modifying the user or systemd service, this change will cause backwards incompatible breakage.
+
 - `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
 - `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2.  `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index a80947a02063..67686577370f 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -302,7 +302,7 @@ in
       # stanchion = 262; # unused, removed 2020-10-14
       # riak-cs = 263; # unused, removed 2020-10-14
       infinoted = 264;
-      sickbeard = 265;
+      sickgear = 265;
       headphones = 266;
       # couchpotato = 267; # unused, removed 2022-01-01
       # gogs = 268; # unused, removed in 2024-10-12
@@ -629,7 +629,7 @@ in
       # stanchion = 262; # unused, removed 2020-10-14
       # riak-cs = 263; # unused, removed 2020-10-14
       infinoted = 264;
-      sickbeard = 265;
+      sickgear = 265;
       headphones = 266;
       # couchpotato = 267; # unused, removed 2022-01-01
       # gogs = 268; # unused, removed in 2024-10-12
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e74de035e663..5711ce27f502 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -998,7 +998,7 @@
   ./services/misc/serviio.nix
   ./services/misc/shelfmark.nix
   ./services/misc/shoko.nix
-  ./services/misc/sickbeard.nix
+  ./services/misc/sickgear.nix
   ./services/misc/snapper.nix
   ./services/misc/soft-serve.nix
   ./services/misc/spice-autorandr.nix
diff --git a/nixos/modules/services/misc/sickbeard.nix b/nixos/modules/services/misc/sickbeard.nix
deleted file mode 100644
index 7eaa04d7068e..000000000000
--- a/nixos/modules/services/misc/sickbeard.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  config,
-  lib,
-  options,
-  pkgs,
-  ...
-}:
-let
-
-  name = "sickbeard";
-
-  cfg = config.services.sickbeard;
-  opt = options.services.sickbeard;
-  sickbeard = cfg.package;
-
-in
-{
-
-  ###### interface
-
-  options = {
-    services.sickbeard = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the sickbeard server.";
-      };
-      package = lib.mkPackageOption pkgs "sickbeard" {
-        example = "sickrage";
-        extraDescription = ''
-          Enable `pkgs.sickrage` or `pkgs.sickgear`
-          as an alternative to SickBeard
-        '';
-      };
-      dataDir = lib.mkOption {
-        type = lib.types.path;
-        default = "/var/lib/${name}";
-        description = "Path where to store data files.";
-      };
-      configFile = lib.mkOption {
-        type = lib.types.path;
-        default = "${cfg.dataDir}/config.ini";
-        defaultText = lib.literalExpression ''"''${config.${opt.dataDir}}/config.ini"'';
-        description = "Path to config file.";
-      };
-      port = lib.mkOption {
-        type = lib.types.port;
-        default = 8081;
-        description = "Port to bind to.";
-      };
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = name;
-        description = "User to run the service as";
-      };
-      group = lib.mkOption {
-        type = lib.types.str;
-        default = name;
-        description = "Group to run the service as";
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = lib.mkIf cfg.enable {
-
-    users.users = lib.optionalAttrs (cfg.user == name) {
-      ${name} = {
-        uid = config.ids.uids.sickbeard;
-        group = cfg.group;
-        description = "sickbeard user";
-        home = cfg.dataDir;
-        createHome = true;
-      };
-    };
-
-    users.groups = lib.optionalAttrs (cfg.group == name) {
-      ${name}.gid = config.ids.gids.sickbeard;
-    };
-
-    systemd.services.sickbeard = {
-      description = "Sickbeard Server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${sickbeard}/bin/${sickbeard.pname} --datadir ${cfg.dataDir} --config ${cfg.configFile} --port ${toString cfg.port}";
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sickgear.nix b/nixos/modules/services/misc/sickgear.nix
new file mode 100644
index 000000000000..52a2b46149ac
--- /dev/null
+++ b/nixos/modules/services/misc/sickgear.nix
@@ -0,0 +1,102 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.sickgear;
+  opt = options.services.sickgear;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "sickbeard" ] [ "services" "sickgear" ])
+  ];
+
+  ###### interface
+
+  options = {
+    services.sickgear = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to enable the sickgear server.";
+      };
+      package = lib.mkPackageOption pkgs "sickgear" { };
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default =
+          if lib.versionAtLeast config.system.stateVersion "26.11" then
+            "/var/lib/sickgear"
+          else
+            "/var/lib/sickbeard";
+        defaultText = lib.literalExpression ''
+          if lib.versionAtLeast config.system.stateVersion "26.11" then
+            "/var/lib/sickgear"
+          else
+            "/var/lib/sickbeard"
+        '';
+        description = "Path where to store data files.";
+      };
+      configFile = lib.mkOption {
+        type = lib.types.path;
+        default = "${cfg.dataDir}/config.ini";
+        defaultText = lib.literalExpression ''"''${config.${opt.dataDir}}/config.ini"'';
+        description = "Path to config file.";
+      };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8081;
+        description = "Port to bind to.";
+      };
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = if lib.versionAtLeast config.system.stateVersion "26.11" then "sickgear" else "sickbeard";
+        defaultText = lib.literalExpression ''
+          if lib.versionAtLeast config.system.stateVersion "26.11" then "sickgear" else "sickbeard"
+        '';
+        description = "User to run the service as";
+      };
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = if lib.versionAtLeast config.system.stateVersion "26.11" then "sickgear" else "sickbeard";
+        defaultText = lib.literalExpression ''
+          if lib.versionAtLeast config.system.stateVersion "26.11" then "sickgear" else "sickbeard"
+        '';
+        description = "Group to run the service as";
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+
+    users.users = lib.optionalAttrs (cfg.user == opt.user.default) {
+      ${cfg.user} = {
+        uid = config.ids.uids.sickgear;
+        group = cfg.group;
+        description = "sickgear user";
+        home = cfg.dataDir;
+        createHome = true;
+      };
+    };
+
+    users.groups = lib.optionalAttrs (cfg.group == opt.user.default) {
+      ${cfg.group}.gid = config.ids.gids.sickgear;
+    };
+
+    systemd.services.sickgear = {
+      description = "Sickgear Server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${lib.getExe cfg.package} --datadir ${cfg.dataDir} --config ${cfg.configFile} --port ${toString cfg.port}";
+      };
+    };
+  };
+}
