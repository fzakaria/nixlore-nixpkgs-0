From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Fri, 10 Apr 2026 09:55:19 +0000
Message-ID: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
In-Reply-To: <508573@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573/commits/4432ff3c2ff512ef0ddb33f809dce3f5c8fb96b3
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md       |   8 +
 nixos/modules/services/logging/graylog.nix | 300 +++++++++++++--------
 nixos/tests/graylog.nix                    |  78 ++++--
 pkgs/by-name/op/opensearch-2/package.nix   |  74 +++++
 pkgs/tools/misc/graylog/7.0.nix            |  15 ++
 pkgs/tools/misc/graylog/graylog.nix        |  34 ++-
 pkgs/top-level/all-packages.nix            |  10 +-
 7 files changed, 365 insertions(+), 154 deletions(-)
 create mode 100644 pkgs/by-name/op/opensearch-2/package.nix
 create mode 100644 pkgs/tools/misc/graylog/7.0.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index f19364281c28..eb5ed248a91d 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -238,6 +238,14 @@
 
 - `services.taskchampion-sync-server` module have been added an option `services.taskchampion-sync-server.dynamicUser` to use systemd's DynamicUser feature. This is enabled by default when stateVersion is at least 26.05, and disabled otherwise. If you need this feature, you need to set `services.taskchampion-sync-server.dynamicUser` to `true` and migrate `/var/lib/taskchampion-sync-server` to `/var/lib/private/taskchampion-sync-server`.
 
+- Graylog has been updated to 7.0
+  This introduces some breaking changes Refer to the [upstream migration guide](https://go2docs.graylog.org/current/upgrading_graylog/upgrade_to_graylog_7.0.htm#BreakingChanges) for details.
+
+- The `services.graylog` module has been refactored with the following breaking changes:
+   - The `services.graylog.extraConfig` option has been removed. Configuration should now be specified directly via `services.graylog.settings`.
+   - The `services.graylog.passwordSecret` option has been removed. Use `services.graylog.passwordSecretFile` to securely load from a file via systemd credencials.
+   - The `services.graylog.rootPasswordSha2` option has been removed. Use `services.graylog.rootPasswordSha2File` to securely load from a file via systemd credencials.
+
 - Package `jellyseerr` has been renamed to `seerr` following the upstream rename.
 
 - The default packages in `services.jenkins.packages` have been dropped, since not every Jenkins installation needs any package at all. It's more reasonable to leave it empty and let users configure what they need.
diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index 299fb8b07168..d94c4a16a5dc 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -7,20 +7,11 @@
 let
   cfg = config.services.graylog;
 
-  confFile = pkgs.writeText "graylog.conf" ''
-    is_master = ${lib.boolToString cfg.isMaster}
-    node_id_file = ${cfg.nodeIdFile}
-    password_secret = ${cfg.passwordSecret}
-    root_username = ${cfg.rootUsername}
-    root_password_sha2 = ${cfg.rootPasswordSha2}
-    elasticsearch_hosts = ${lib.concatStringsSep "," cfg.elasticsearchHosts}
-    message_journal_dir = ${cfg.messageJournalDir}
-    mongodb_uri = ${cfg.mongodbUri}
-    plugin_dir = /var/lib/graylog/plugins
-    data_dir = ${cfg.dataDir}
-
-    ${cfg.extraConfig}
-  '';
+  settings-ini = pkgs.writeText "graylog.conf" (
+    lib.generators.toINIWithGlobalSection { listsAsDuplicateKeys = true; } {
+      globalSection = cfg.settings;
+    }
+  );
 
   glPlugins = pkgs.buildEnv {
     name = "graylog-plugins";
@@ -28,123 +19,184 @@ let
   };
 
 in
-
 {
-  ###### interface
+  options.services.graylog = {
+    enable = lib.mkEnableOption "Graylog, a log management solution.";
+    package = lib.mkPackageOption pkgs "graylog" { };
 
-  options = {
+    enableLocalMongoDB = lib.mkEnableOption "a local MongoDB instance.";
 
-    services.graylog = {
+    settings = lib.mkOption {
+      default = { };
+      type = lib.types.submodule {
+        freeformType = lib.types.anything;
+        options = {
+          is_master = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Whether this is the master instance of your Graylog cluster.";
+          };
 
-      enable = lib.mkEnableOption "Graylog, a log management solution";
+          node_id_file = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/graylog/server/node-id";
+            description = "Path of the file containing the graylog node-id.";
+          };
 
-      package = lib.mkPackageOption pkgs "graylog" {
-        example = "graylog-6_0";
-      };
+          root_username = lib.mkOption {
+            type = lib.types.str;
+            default = "admin";
+            description = "Name of the default administrator user.";
+          };
 
-      user = lib.mkOption {
-        type = lib.types.str;
-        default = "graylog";
-        description = "User account under which graylog runs";
-      };
+          message_journal_dir = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/graylog/data/journal";
+            description = ''
+              The directory which will be used to store the message journal.
+              The directory must be exclusively used by Graylog and must not contain
+              any other files than the ones created by Graylog itself.
+            '';
+          };
 
-      isMaster = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = "Whether this is the master instance of your Graylog cluster";
-      };
+          plugin_dir = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/graylog/plugins";
+            description = "Directory used to store Graylog server plugins.";
+          };
 
-      nodeIdFile = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/graylog/server/node-id";
-        description = "Path of the file containing the graylog node-id";
-      };
+          data_dir = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/graylog/data";
+            description = "Directory used to store Graylog server state.";
+          };
 
-      passwordSecret = lib.mkOption {
-        type = lib.types.str;
-        description = ''
-          You MUST set a secret to secure/pepper the stored user passwords here. Use at least 64 characters.
-          Generate one by using for example: pwgen -N 1 -s 96
-        '';
-      };
+          mongodb_uri = lib.mkOption {
+            type = lib.types.str;
+            default = "mongodb://127.0.0.1:27017/graylog";
+            description = ''
+              MongoDB connection string.
+              See http://docs.mongodb.org/manual/reference/connection-string/ for details.
+            '';
+          };
 
-      rootUsername = lib.mkOption {
-        type = lib.types.str;
-        default = "admin";
-        description = "Name of the default administrator user";
+        };
       };
-
-      rootPasswordSha2 = lib.mkOption {
-        type = lib.types.str;
-        example = "e3c652f0ba0b4801205814f8b6bc49672c4c74e25b497770bb89b22cdeb4e952";
-        description = ''
-          You MUST specify a hash password for the root user (which you only need to initially set up the
-          system and in case you lose connectivity to your authentication backend)
-          This password cannot be changed using the API or via the web interface. If you need to change it,
-          modify it here.
-          Create one by using for example: echo -n yourpassword | shasum -a 256
-          and use the resulting hash value as string for the option
-        '';
+      example = {
+        is_master = true;
+        http_bind_address = "127.0.0.1:9000";
+        http_external_uri = "http://127.0.0.1:9000/";
+        mongodb_uri = "mongodb://127.0.0.1:27017/graylog";
       };
+      description = ''
+        Configuration for Graylog, as a structured Nix attribute set.
 
-      elasticsearchHosts = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        example = lib.literalExpression ''[ "http://node1:9200" "http://user:password@node2:19200" ]'';
-        description = "List of valid URIs of the http ports of your elastic nodes. If one or more of your elasticsearch hosts require authentication, include the credentials in each node URI that requires authentication";
-      };
+        If you specify settings here, they will be used as persistent
+        configuration and Graylog will retain the same configuration
+        across restarts.
 
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/graylog/data";
-        description = "Directory used to store Graylog server state.";
-      };
+        For a complete list of available options, see:
+        https://go2docs.graylog.org/current/setting_up_graylog/server_configuration_settings_reference.htm
+      '';
+    };
 
-      messageJournalDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/lib/graylog/data/journal";
-        description = "The directory which will be used to store the message journal. The directory must be exclusively used by Graylog and must not contain any other files than the ones created by Graylog itself";
-      };
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "graylog";
+      description = "User account under which graylog runs.";
+    };
 
-      mongodbUri = lib.mkOption {
-        type = lib.types.str;
-        default = "mongodb://localhost/graylog";
-        description = "MongoDB connection string. See http://docs.mongodb.org/manual/reference/connection-string/ for details";
-      };
+    passwordSecretFile = lib.mkOption {
+      type = lib.types.path;
+      description = ''
+        Path of the file containing the secret to secure/pepper the stored user passwords here.
 
-      extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = "Any other configuration options you might want to add";
-      };
+        You MUST set a secret here. Use at least 64 characters.
+        Generate one by using for example: pwgen -N 1 -s 96
+      '';
+    };
 
-      plugins = lib.mkOption {
-        description = "Extra graylog plugins";
-        default = [ ];
-        type = lib.types.listOf lib.types.package;
-      };
+    rootPasswordSha2File = lib.mkOption {
+      type = lib.types.path;
+      description = ''
+        Path of the file containing a hash password for the root user.
+
+        You MUST specify a hash password for the root user (which you only need
+        to initially set up the system and in case you lose connectivity to your
+        authentication backend). This password cannot be changed using the API
+        or via the web interface. If you need to change it, modify it here.
+
+        Create one by using for example: echo -n yourpassword | shasum -a 256
+        and use the resulting hash value as string for the option.
+      '';
+    };
+
+    elasticsearchHosts = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      apply = lib.concatStringsSep ",";
+      example = lib.literalExpression ''[ "http://node1:9200" "http://user:password@node2:19200" ]'';
+      description = ''
+        List of valid URIs of the http ports of your elastic nodes. If one or more
+        of your elasticsearch hosts require authentication, include the credentials
+        in each node URI that requires authentication.
+      '';
+    };
 
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = "Extra graylog plugins.";
     };
+
   };
 
-  ###### implementation
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "graylog" "isMaster" ]
+      [ "services" "graylog" "settings" "is_master" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "graylog" "nodeIdFile" ]
+      [ "services" "graylog" "settings" "node_id_file" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "graylog" "rootUsername" ]
+      [ "services" "graylog" "settings" "root_username" ]
+    )
+    (lib.mkRemovedOptionModule [
+      "services"
+      "graylog"
+      "passwordSecret"
+    ] "Please instead use `services.graylog.passwordSecretFile`")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "graylog"
+      "rootPasswordSha2"
+    ] "Please instead use `services.graylog.rootPasswordSha2File`")
+    (lib.mkRenamedOptionModule
+      [ "services" "graylog" "dataDir" ]
+      [ "services" "graylog" "settings" "data_dir" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "graylog" "messageJournalDir" ]
+      [ "services" "graylog" "settings" "message_journal_dir" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "services" "graylog" "mongodbUri" ]
+      [ "services" "graylog" "settings" "mongodb_uri" ]
+    )
+    (lib.mkRemovedOptionModule [
+      "services"
+      "graylog"
+      "extraConfig"
+    ] "Please instead use `services.graylog.settings`")
+  ];
 
   config = lib.mkIf cfg.enable {
 
-    # Note: when changing the default, make it conditional on
-    # ‘system.stateVersion’ to maintain compatibility with existing
-    # systems!
-    services.graylog.package =
-      let
-        mkThrow = ver: throw "graylog-${ver} was removed, please upgrade your graylog version.";
-        base =
-          if lib.versionAtLeast config.system.stateVersion "25.05" then
-            pkgs.graylog-6_0
-          else if lib.versionAtLeast config.system.stateVersion "23.05" then
-            mkThrow "5_1"
-          else
-            mkThrow "3_3";
-      in
-      lib.mkDefault base;
+    services.mongodb = lib.mkIf cfg.enableLocalMongoDB {
+      enable = true;
+    };
 
     users.users = lib.mkIf (cfg.user == "graylog") {
       graylog = {
@@ -156,38 +208,52 @@ in
     users.groups = lib.mkIf (cfg.user == "graylog") { graylog = { }; };
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.messageJournalDir}' - ${cfg.user} - - -"
+      "d '${cfg.settings.message_journal_dir}' - ${cfg.user} - - -"
     ];
 
+    services.opensearch.package = lib.mkDefault pkgs.opensearch-2;
+
     systemd.services.graylog = {
       description = "Graylog Server";
       wantedBy = [ "multi-user.target" ];
-      environment = {
-        GRAYLOG_CONF = "${confFile}";
-      };
+      after = [ "network.target" ] ++ lib.optionals cfg.enableLocalMongoDB [ "mongodb.service" ];
+      environment.GRAYLOG_CONF = "${settings-ini}";
       path = [
         pkgs.which
         pkgs.procps
+        pkgs.bash
       ];
       preStart = ''
         rm -rf /var/lib/graylog/plugins || true
         mkdir -p /var/lib/graylog/plugins -m 755
 
-        mkdir -p "$(dirname ${cfg.nodeIdFile})"
-        chown -R ${cfg.user} "$(dirname ${cfg.nodeIdFile})"
-
-        for declarativeplugin in `ls ${glPlugins}/bin/`; do
-          ln -sf ${glPlugins}/bin/$declarativeplugin /var/lib/graylog/plugins/$declarativeplugin
-        done
+        mkdir -p "$(dirname ${cfg.settings.node_id_file})"
+        chown -R ${cfg.user} "$(dirname ${cfg.settings.node_id_file})"
+        if [ -d "${glPlugins}/bin" ]; then
+          for declarativeplugin in `ls ${glPlugins}/bin/`; do
+            ln -sf ${glPlugins}/bin/$declarativeplugin /var/lib/graylog/plugins/$declarativeplugin
+          done
+        fi
         for includedplugin in `ls ${cfg.package}/plugin/`; do
           ln -s ${cfg.package}/plugin/$includedplugin /var/lib/graylog/plugins/$includedplugin || true
         done
       '';
       serviceConfig = {
+        LoadCredential = [
+          "passwordSecret:${cfg.passwordSecretFile}"
+          "rootSha2:${cfg.rootPasswordSha2File}"
+        ];
         User = "${cfg.user}";
         StateDirectory = "graylog";
-        ExecStart = "${cfg.package}/bin/graylogctl run";
       };
+      script = ''
+        set -eou pipefail
+        shopt -s inherit_errexit
+
+        GRAYLOG_PASSWORD_SECRET="$(<"$CREDENTIALS_DIRECTORY/passwordSecret")" \
+        GRAYLOG_ROOT_PASSWORD_SHA2="$(<"$CREDENTIALS_DIRECTORY/rootSha2")" \
+        ${cfg.package}/bin/graylogctl run
+      '';
     };
   };
 }
diff --git a/nixos/tests/graylog.nix b/nixos/tests/graylog.nix
index 32c419378713..749368ae0648 100644
--- a/nixos/tests/graylog.nix
+++ b/nixos/tests/graylog.nix
@@ -1,7 +1,11 @@
-{ pkgs, lib, ... }:
+# Run this test with NIXPKGS_ALLOW_UNFREE=1
+{ lib, pkgs, ... }:
 {
   name = "graylog";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [
+    bbenno
+    robertjakub
+  ];
 
   nodes.machine =
     { pkgs, ... }:
@@ -9,27 +13,28 @@
       virtualisation.memorySize = 4096;
       virtualisation.diskSize = 1024 * 6;
 
-      services.mongodb.enable = true;
-      services.elasticsearch.enable = true;
-      services.elasticsearch.extraConf = ''
-        network.publish_host: 127.0.0.1
-        network.bind_host: 127.0.0.1
-      '';
+      # use community-edition for tests
+      services.mongodb.package = pkgs.mongodb-ce;
 
-      services.graylog = {
+      services.opensearch = {
         enable = true;
-        passwordSecret = "YGhZ59wXMrYOojx5xdgEpBpDw2N6FbhM4lTtaJ1KPxxmKrUvSlDbtWArwAWMQ5LKx1ojHEVrQrBMVRdXbRyZLqffoUzHfssc";
-        elasticsearchHosts = [ "http://localhost:9200" ];
+        extraJavaOptions = [ "-Djava.net.preferIPv4Stack=true" ];
+        settings.network.host = "127.0.0.1";
+      };
 
-        # `echo -n "nixos" | shasum -a 256`
-        rootPasswordSha2 = "6ed332bcfa615381511d4d5ba44a293bb476f368f7e9e304f0dff50230d1a85b";
+      services.graylog = {
+        enable = true;
+        enableLocalMongoDB = true;
+        elasticsearchHosts = [ "http://127.0.0.1:9200" ];
+        passwordSecretFile = "/run/graylog-passwordsecret";
+        rootPasswordSha2File = "/run/graylog-rootpasswordsha2";
       };
 
       environment.systemPackages = [ pkgs.jq ];
 
       systemd.services.graylog.path = [ pkgs.netcat ];
       systemd.services.graylog.preStart = ''
-        until nc -z localhost 9200; do
+        until nc -z 127.0.0.1 9200; do
           sleep 2
         done
       '';
@@ -72,17 +77,52 @@
           facility = "Test";
         }
       );
+
+      passwordSecret = "YGhZ59wXMrYOojx5xdgEpBpDw2N6FbhM4lTtaJ1KPxxmKrUvSlDbtWArwAWMQ5LKx1ojHEVrQrBMVRdXbRyZLqffoUzHfssc";
+      # `echo -n "nixos" | shasum -a 256`
+      rootPasswordSha2 = "6ed332bcfa615381511d4d5ba44a293bb476f368f7e9e304f0dff50230d1a85b";
     in
     ''
       machine.start()
+      machine.execute("echo \"${passwordSecret}\" > /run/graylog-passwordsecret && chmod 400 /run/graylog-passwordsecret")
+      machine.execute("echo \"${rootPasswordSha2}\" > /run/graylog-rootpasswordsha2 && chmod 400 /run/graylog-rootpasswordsha2")
       machine.wait_for_unit("graylog.service")
 
-      machine.wait_until_succeeds(
-        "journalctl -o cat -u graylog.service | grep 'Started REST API at <127.0.0.1:9000>'"
+      line = machine.wait_until_succeeds(
+        "journalctl -o cat -u graylog.service | grep 'Initial configuration is accessible at 127.0.0.1:9000'"
       )
 
+      import re
+
+      m = re.search(r"password '([^']+)'", line)
+      assert m, f"Could not extract password from: {line}"
+
+      password = m.group(1)
+
+      print("Extracted password:", password)
+
       machine.wait_for_open_port(9000)
-      machine.succeed("curl -sSfL http://127.0.0.1:9000/")
+      machine.succeed("curl -sSL http://127.0.0.1:9000/")
+
+      machine.succeed("curl 'http://localhost:9000/api/ca/create'"
+        + " -X POST"
+        + f" -u 'admin:{password}'"
+        + " -H 'Accept: application/json'"
+        + " -H 'Content-Type: application/json'"
+        + " --data-raw '{\"organization\":\"Graylog CA\"}'")
+
+      machine.succeed("curl 'http://localhost:9000/api/renewal_policy'"
+        + " -X POST"
+        + f" -u 'admin:{password}'"
+        + " -H 'Accept: application/json'"
+        + " -H 'Content-Type: application/json'"
+        + " --data-raw '{\"mode\":\"Automatic\",\"certificate_lifetime\":\"P30D\"}'")
+
+      machine.succeed("curl 'http://localhost:9000/api/status/skip-config'"
+        + " -X POST"
+        + f" -u 'admin:{password}'"
+        + " -H 'Accept: application/json'"
+        + " -H 'Content-Type: application/json'")
 
       machine.wait_until_succeeds(
         "journalctl -o cat -u graylog.service | grep 'Graylog server up and running'"
@@ -127,12 +167,14 @@
 
       machine.succeed(
           'test "$(curl -X GET '
-          + "-sSfL 'http://127.0.0.1:9000/api/search/universal/relative?query=*' "
+          + "-sSfL 'http://127.0.0.1:9000/api/search/universal/relative?query=*&range=300&fields=*' "
           + f"-u {session}:session "
           + "-H 'Accept: application/json' "
           + "-H 'Content-Type: application/json' "
           + "-H 'x-requested-by: cli'"
           + ' | jq \'.total_results\' | xargs echo)" = "1"'
       )
+
+      machine.shutdown()
     '';
 }
diff --git a/pkgs/by-name/op/opensearch-2/package.nix b/pkgs/by-name/op/opensearch-2/package.nix
new file mode 100644
index 000000000000..6a284298bf3d
--- /dev/null
+++ b/pkgs/by-name/op/opensearch-2/package.nix
@@ -0,0 +1,74 @@
+{
+  coreutils,
+  fetchurl,
+  gnugrep,
+  jre_headless,
+  lib,
+  makeBinaryWrapper,
+  nixosTests,
+  stdenv,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opensearch";
+  version = "2.19.5";
+
+  src = fetchurl {
+    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${finalAttrs.version}/opensearch-${finalAttrs.version}-linux-x64.tar.gz";
+    hash = "sha256-DRI3w/JLHSR720l4R2twc1tXaBkSoTK6doEtEaJ2BM8=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    jre_headless
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+
+    substituteInPlace $out/bin/opensearch \
+      --replace 'bin/opensearch-keystore' "$out/bin/opensearch-keystore"
+
+    wrapProgram $out/bin/opensearch \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          gnugrep
+          coreutils
+        ]
+      }" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [ stdenv.cc.cc ]
+      }:$out/plugins/opensearch-knn/lib/" \
+      --set JAVA_HOME "${jre_headless}"
+
+    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jre_headless}"
+
+    rm $out/bin/opensearch-cli
+
+    runHook postInstall
+  '';
+
+  passthru.tests = nixosTests.opensearch;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Open Source, Distributed, RESTful Search Engine";
+    homepage = "https://github.com/opensearch-project/OpenSearch";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+  };
+})
diff --git a/pkgs/tools/misc/graylog/7.0.nix b/pkgs/tools/misc/graylog/7.0.nix
new file mode 100644
index 000000000000..81dc2defbe7d
--- /dev/null
+++ b/pkgs/tools/misc/graylog/7.0.nix
@@ -0,0 +1,15 @@
+{ callPackage, lib, ... }:
+let
+  buildGraylog = callPackage ./graylog.nix { };
+in
+buildGraylog {
+  version = "7.0.6";
+  hash = "sha256-x4V5Bfw2QluWL0UrRa0nPZ2X0HbXsZ8AzbbRP5ZxV3o=";
+  maintainers = with lib.maintainers; [
+    bbenno
+    etwas
+    robertjakub
+    f2k1de
+  ];
+  license = lib.licenses.sspl;
+}
diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 7a605a9693f5..e1fed42be9c2 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -3,19 +3,19 @@
   stdenv,
   fetchurl,
   makeWrapper,
-  openjdk11_headless,
   openjdk17_headless,
-  systemd,
+  openjdk21_headless,
   nixosTests,
+  udev,
+  systemd,
 }:
-
 {
   version,
   hash,
   maintainers,
   license,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "graylog_${lib.versions.majorMinor version}";
   inherit version;
 
@@ -25,13 +25,19 @@ stdenv.mkDerivation rec {
   };
 
   dontBuild = true;
-
   nativeBuildInputs = [ makeWrapper ];
+
   makeWrapperArgs = [
     "--set-default"
     "JAVA_HOME"
-    "${if (lib.versionAtLeast version "5.0") then openjdk17_headless else openjdk11_headless}"
+    "${if (lib.versionAtLeast version "7.0") then openjdk21_headless else openjdk17_headless}"
+    "--set-default"
+    "JAVA_CMD"
+    "$JAVA_HOME/bin/java"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemd ]}"
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"
   ];
 
   passthru.tests = { inherit (nixosTests) graylog; };
@@ -39,16 +45,16 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out
     cp -r {graylog.jar,bin,plugin} $out
-  ''
-  + lib.optionalString (lib.versionOlder version "4.3") ''
-    cp -r lib $out
-  ''
-  + ''
-    wrapProgram $out/bin/graylogctl $makeWrapperArgs
   '';
+  postFixup = ''
+    wrapProgram $out/bin/graylogctl ''${makeWrapperArgs[@]}
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   meta = {
-    description = "Open source log management solution";
+    description = "Self-Managed Log Management";
     homepage = "https://www.graylog.org/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     inherit license;
@@ -56,4 +62,4 @@ stdenv.mkDerivation rec {
     mainProgram = "graylogctl";
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a38b42518c49..f2dfaa59dbf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2530,17 +2530,17 @@ with pkgs;
 
   grails = callPackage ../development/web/grails { jdk = null; };
 
-  graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
-
   inherit
     ({
-      graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
+      graylog-7_0 = callPackage ../tools/misc/graylog/7.0.nix { };
     })
-    graylog-6_1
+    graylog-7_0
     ;
 
+  graylog = graylog-7_0;
+
   graylogPlugins = recurseIntoAttrs (
-    callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog-6_0; }
+    callPackage ../tools/misc/graylog/plugins.nix { graylogPackage = graylog; }
   );
 
   graphviz = callPackage ../tools/graphics/graphviz { };
