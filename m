From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra: drop
Date: Thu, 26 Mar 2026 19:47:00 +0000
Message-ID: <503834.patch.82f32a8d7dc9@nixpkgs.nixlore.dev>
In-Reply-To: <503834@nixpkgs.nixlore.dev>
References: <503834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503834/commits/82f32a8d7dc9c07d5047562cca758cc1876d9a29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with

    error: sphinx-9.1.0 not supported for interpreter python3.11
---
 nixos/modules/misc/ids.nix                    |   4 +-
 nixos/modules/module-list.nix                 |   1 -
 .../modules/services/databases/cassandra.nix  | 578 ------------------
 nixos/tests/all-tests.nix                     |   4 -
 nixos/tests/cassandra.nix                     | 159 -----
 pkgs/servers/nosql/cassandra/3.0.json         |   4 -
 pkgs/servers/nosql/cassandra/3.0.nix          |   8 -
 pkgs/servers/nosql/cassandra/3.11.json        |   4 -
 pkgs/servers/nosql/cassandra/3.11.nix         |   8 -
 pkgs/servers/nosql/cassandra/4.json           |   4 -
 pkgs/servers/nosql/cassandra/4.nix            |   9 -
 pkgs/servers/nosql/cassandra/generic.nix      | 146 -----
 .../servers/nosql/cassandra/update-script.nix |  61 --
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   8 -
 15 files changed, 4 insertions(+), 996 deletions(-)
 delete mode 100644 nixos/modules/services/databases/cassandra.nix
 delete mode 100644 nixos/tests/cassandra.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/3.0.json
 delete mode 100644 pkgs/servers/nosql/cassandra/3.0.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/3.11.json
 delete mode 100644 pkgs/servers/nosql/cassandra/3.11.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/4.json
 delete mode 100644 pkgs/servers/nosql/cassandra/4.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/generic.nix
 delete mode 100644 pkgs/servers/nosql/cassandra/update-script.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index ecc3b3c355dc..c940a213eee7 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -337,7 +337,7 @@ in
       hadoop = 297;
       #hydron = 298; # removed 2024-08-03
       cfssl = 299;
-      cassandra = 300;
+      #cassandra = 300; # removed 2026-03-26
       qemu-libvirtd = 301;
       # kvm = 302; # unused
       # render = 303; # unused
@@ -663,7 +663,7 @@ in
       hadoop = 297;
       #hydron = 298; # removed 2024-08-03
       cfssl = 299;
-      cassandra = 300;
+      #cassandra = 300; # removed 2026-03-26
       qemu-libvirtd = 301;
       kvm = 302; # default udev rules from systemd requires these
       render = 303; # default udev rules from systemd requires these
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d7c1d129abb3..b4b287bd9277 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -519,7 +519,6 @@
   ./services/continuous-integration/woodpecker/agents.nix
   ./services/continuous-integration/woodpecker/server.nix
   ./services/databases/aerospike.nix
-  ./services/databases/cassandra.nix
   ./services/databases/chromadb.nix
   ./services/databases/clickhouse.nix
   ./services/databases/cockroachdb.nix
diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
deleted file mode 100644
index 2161fc13ea59..000000000000
--- a/nixos/modules/services/databases/cassandra.nix
+++ /dev/null
@@ -1,578 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (lib)
-    concatStringsSep
-    flip
-    literalMD
-    literalExpression
-    optionalAttrs
-    optionals
-    recursiveUpdate
-    mkEnableOption
-    mkPackageOption
-    mkIf
-    mkOption
-    types
-    versionAtLeast
-    ;
-
-  cfg = config.services.cassandra;
-
-  defaultUser = "cassandra";
-
-  cassandraConfig = flip recursiveUpdate cfg.extraConfig (
-    {
-      commitlog_sync = "batch";
-      commitlog_sync_batch_window_in_ms = 2;
-      start_native_transport = cfg.allowClients;
-      cluster_name = cfg.clusterName;
-      partitioner = "org.apache.cassandra.dht.Murmur3Partitioner";
-      endpoint_snitch = "SimpleSnitch";
-      data_file_directories = [ "${cfg.homeDir}/data" ];
-      commitlog_directory = "${cfg.homeDir}/commitlog";
-      saved_caches_directory = "${cfg.homeDir}/saved_caches";
-      hints_directory = "${cfg.homeDir}/hints";
-    }
-    // optionalAttrs (cfg.seedAddresses != [ ]) {
-      seed_provider = [
-        {
-          class_name = "org.apache.cassandra.locator.SimpleSeedProvider";
-          parameters = [ { seeds = concatStringsSep "," cfg.seedAddresses; } ];
-        }
-      ];
-    }
-  );
-
-  cassandraConfigWithAddresses =
-    cassandraConfig
-    // (
-      if cfg.listenAddress == null then
-        { listen_interface = cfg.listenInterface; }
-      else
-        { listen_address = cfg.listenAddress; }
-    )
-    // (
-      if cfg.rpcAddress == null then
-        { rpc_interface = cfg.rpcInterface; }
-      else
-        { rpc_address = cfg.rpcAddress; }
-    );
-
-  cassandraEtc = pkgs.stdenv.mkDerivation {
-    name = "cassandra-etc";
-
-    cassandraYaml = builtins.toJSON cassandraConfigWithAddresses;
-    cassandraEnvPkg = "${cfg.package}/conf/cassandra-env.sh";
-    cassandraLogbackConfig = pkgs.writeText "logback.xml" cfg.logbackConfig;
-
-    passAsFile = [ "extraEnvSh" ];
-    inherit (cfg) extraEnvSh package;
-
-    buildCommand = ''
-      mkdir -p "$out"
-
-      echo "$cassandraYaml" > "$out/cassandra.yaml"
-      ln -s "$cassandraLogbackConfig" "$out/logback.xml"
-
-      ( cat "$cassandraEnvPkg"
-        echo "# lines from services.cassandra.extraEnvSh: "
-        cat "$extraEnvShPath"
-      ) > "$out/cassandra-env.sh"
-
-      # Delete default JMX Port, otherwise we can't set it using env variable
-      sed -i '/JMX_PORT="7199"/d' "$out/cassandra-env.sh"
-
-      # Delete default password file
-      sed -i '/-Dcom.sun.management.jmxremote.password.file=\/etc\/cassandra\/jmxremote.password/d' "$out/cassandra-env.sh"
-
-      cp $package/conf/jvm*.options $out/
-    '';
-  };
-
-  defaultJmxRolesFile = builtins.foldl' (left: right: left + right) "" (
-    map (role: "${role.username} ${role.password}") cfg.jmxRoles
-  );
-
-  fullJvmOptions =
-    cfg.jvmOpts
-    ++ [
-      # Historically, we don't use a log dir, whereas the upstream scripts do
-      # expect this. We override those by providing our own -Xlog:gc flag.
-      "-Xlog:gc=warning,heap*=warning,age*=warning,safepoint=warning,promotion*=warning"
-    ]
-    ++ optionals (cfg.jmxRoles != [ ]) [
-      "-Dcom.sun.management.jmxremote.authenticate=true"
-      "-Dcom.sun.management.jmxremote.password.file=${cfg.jmxRolesFile}"
-    ]
-    ++ optionals cfg.remoteJmx [
-      "-Djava.rmi.server.hostname=${cfg.rpcAddress}"
-    ];
-
-  commonEnv = {
-    # Sufficient for cassandra 2.x, 3.x
-    CASSANDRA_CONF = "${cassandraEtc}";
-
-    # Required since cassandra 4
-    CASSANDRA_LOGBACK_CONF = "${cassandraEtc}/logback.xml";
-  };
-
-in
-{
-  options.services.cassandra = {
-
-    enable = mkEnableOption ''
-      Apache Cassandra – Scalable and highly available database
-    '';
-
-    clusterName = mkOption {
-      type = types.str;
-      default = "Test Cluster";
-      description = ''
-        The name of the cluster.
-        This setting prevents nodes in one logical cluster from joining
-        another. All nodes in a cluster must have the same value.
-      '';
-    };
-
-    user = mkOption {
-      type = types.str;
-      default = defaultUser;
-      description = "Run Apache Cassandra under this user.";
-    };
-
-    group = mkOption {
-      type = types.str;
-      default = defaultUser;
-      description = "Run Apache Cassandra under this group.";
-    };
-
-    homeDir = mkOption {
-      type = types.path;
-      default = "/var/lib/cassandra";
-      description = ''
-        Home directory for Apache Cassandra.
-      '';
-    };
-
-    package = mkPackageOption pkgs "cassandra" {
-      example = "cassandra_4";
-    };
-
-    jvmOpts = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      description = ''
-        Populate the `JVM_OPT` environment variable.
-      '';
-    };
-
-    listenAddress = mkOption {
-      type = types.nullOr types.str;
-      default = "127.0.0.1";
-      example = null;
-      description = ''
-        Address or interface to bind to and tell other Cassandra nodes
-        to connect to. You _must_ change this if you want multiple
-        nodes to be able to communicate!
-
-        Set {option}`listenAddress` OR {option}`listenInterface`, not both.
-
-        Leaving it blank leaves it up to
-        `InetAddress.getLocalHost()`. This will always do the "Right
-        Thing" _if_ the node is properly configured (hostname, name
-        resolution, etc), and the Right Thing is to use the address
-        associated with the hostname (it might not be).
-
-        Setting {option}`listenAddress` to `0.0.0.0` is always wrong.
-      '';
-    };
-
-    listenInterface = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "eth1";
-      description = ''
-        Set `listenAddress` OR `listenInterface`, not both. Interfaces
-        must correspond to a single address, IP aliasing is not
-        supported.
-      '';
-    };
-
-    rpcAddress = mkOption {
-      type = types.nullOr types.str;
-      default = "127.0.0.1";
-      example = null;
-      description = ''
-        The address or interface to bind the native transport server to.
-
-        Set {option}`rpcAddress` OR {option}`rpcInterface`, not both.
-
-        Leaving {option}`rpcAddress` blank has the same effect as on
-        {option}`listenAddress` (i.e. it will be based on the configured hostname
-        of the node).
-
-        Note that unlike {option}`listenAddress`, you can specify `"0.0.0.0"`, but you
-        must also set `extraConfig.broadcast_rpc_address` to a value other
-        than `"0.0.0.0"`.
-
-        For security reasons, you should not expose this port to the
-        internet. Firewall it if needed.
-      '';
-    };
-
-    rpcInterface = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "eth1";
-      description = ''
-        Set {option}`rpcAddress` OR {option}`rpcInterface`, not both. Interfaces must
-        correspond to a single address, IP aliasing is not supported.
-      '';
-    };
-
-    logbackConfig = mkOption {
-      type = types.lines;
-      default = ''
-        <configuration scan="false">
-          <appender name="STDOUT" class="ch.qos.logback.core.ConsoleAppender">
-            <encoder>
-              <pattern>%-5level %date{HH:mm:ss,SSS} %msg%n</pattern>
-            </encoder>
-          </appender>
-
-          <root level="INFO">
-            <appender-ref ref="STDOUT" />
-          </root>
-
-          <logger name="com.thinkaurelius.thrift" level="ERROR"/>
-        </configuration>
-      '';
-      description = ''
-        XML logback configuration for cassandra
-      '';
-    };
-
-    seedAddresses = mkOption {
-      type = types.listOf types.str;
-      default = [ "127.0.0.1" ];
-      description = ''
-        The addresses of hosts designated as contact points in the cluster. A
-        joining node contacts one of the nodes in the seeds list to learn the
-        topology of the ring.
-        Set to `[ "127.0.0.1" ]` for a single node cluster.
-      '';
-    };
-
-    allowClients = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Enables or disables the native transport server (CQL binary protocol).
-        This server uses the same address as the {option}`rpcAddress`,
-        but the port it uses is not `rpc_port` but
-        `native_transport_port`. See the official Cassandra
-        docs for more information on these variables and set them using
-        {option}`extraConfig`.
-      '';
-    };
-
-    extraConfig = mkOption {
-      type = types.attrs;
-      default = { };
-      example = {
-        commitlog_sync_batch_window_in_ms = 3;
-      };
-      description = ''
-        Extra options to be merged into {file}`cassandra.yaml` as nix attribute set.
-      '';
-    };
-
-    extraEnvSh = mkOption {
-      type = types.lines;
-      default = "";
-      example = literalExpression ''"CLASSPATH=$CLASSPATH:''${extraJar}"'';
-      description = ''
-        Extra shell lines to be appended onto {file}`cassandra-env.sh`.
-      '';
-    };
-
-    fullRepairInterval = mkOption {
-      type = types.nullOr types.str;
-      default = "3w";
-      example = null;
-      description = ''
-        Set the interval how often full repairs are run, i.e.
-        {command}`nodetool repair --full` is executed. See
-        <https://cassandra.apache.org/doc/latest/operating/repair.html>
-        for more information.
-
-        Set to `null` to disable full repairs.
-      '';
-    };
-
-    fullRepairOptions = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      example = [ "--partitioner-range" ];
-      description = ''
-        Options passed through to the full repair command.
-      '';
-    };
-
-    incrementalRepairInterval = mkOption {
-      type = types.nullOr types.str;
-      default = "3d";
-      example = null;
-      description = ''
-        Set the interval how often incremental repairs are run, i.e.
-        {command}`nodetool repair` is executed. See
-        <https://cassandra.apache.org/doc/latest/operating/repair.html>
-        for more information.
-
-        Set to `null` to disable incremental repairs.
-      '';
-    };
-
-    incrementalRepairOptions = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      example = [ "--partitioner-range" ];
-      description = ''
-        Options passed through to the incremental repair command.
-      '';
-    };
-
-    maxHeapSize = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "4G";
-      description = ''
-        Must be left blank or set together with {option}`heapNewSize`.
-        If left blank a sensible value for the available amount of RAM and CPU
-        cores is calculated.
-
-        Override to set the amount of memory to allocate to the JVM at
-        start-up. For production use you may wish to adjust this for your
-        environment. `MAX_HEAP_SIZE` is the total amount of memory dedicated
-        to the Java heap. `HEAP_NEWSIZE` refers to the size of the young
-        generation.
-
-        The main trade-off for the young generation is that the larger it
-        is, the longer GC pause times will be. The shorter it is, the more
-        expensive GC will be (usually).
-      '';
-    };
-
-    heapNewSize = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "800M";
-      description = ''
-        Must be left blank or set together with {option}`heapNewSize`.
-        If left blank a sensible value for the available amount of RAM and CPU
-        cores is calculated.
-
-        Override to set the amount of memory to allocate to the JVM at
-        start-up. For production use you may wish to adjust this for your
-        environment. `HEAP_NEWSIZE` refers to the size of the young
-        generation.
-
-        The main trade-off for the young generation is that the larger it
-        is, the longer GC pause times will be. The shorter it is, the more
-        expensive GC will be (usually).
-
-        The example `HEAP_NEWSIZE` assumes a modern 8-core+ machine for decent pause
-        times. If in doubt, and if you do not particularly want to tweak, go with
-        100 MB per physical CPU core.
-      '';
-    };
-
-    mallocArenaMax = mkOption {
-      type = types.nullOr types.int;
-      default = null;
-      example = 4;
-      description = ''
-        Set this to control the amount of arenas per-thread in glibc.
-      '';
-    };
-
-    remoteJmx = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Cassandra ships with JMX accessible *only* from localhost.
-        To enable remote JMX connections set to true.
-
-        Be sure to also enable authentication and/or TLS.
-        See: <https://wiki.apache.org/cassandra/JmxSecurity>
-      '';
-    };
-
-    jmxPort = mkOption {
-      type = types.port;
-      default = 7199;
-      description = ''
-        Specifies the default port over which Cassandra will be available for
-        JMX connections.
-        For security reasons, you should not expose this port to the internet.
-        Firewall it if needed.
-      '';
-    };
-
-    jmxRoles = mkOption {
-      default = [ ];
-      description = ''
-        Roles that are allowed to access the JMX (e.g. {command}`nodetool`)
-        BEWARE: The passwords will be stored world readable in the nix store.
-                It's recommended to use your own protected file using
-                {option}`jmxRolesFile`
-
-        Doesn't work in versions older than 3.11 because they don't like that
-        it's world readable.
-      '';
-      type = types.listOf (
-        types.submodule {
-          options = {
-            username = mkOption {
-              type = types.str;
-              description = "Username for JMX";
-            };
-            password = mkOption {
-              type = types.str;
-              description = "Password for JMX";
-            };
-          };
-        }
-      );
-    };
-
-    jmxRolesFile = mkOption {
-      type = types.nullOr types.path;
-      default = pkgs.writeText "jmx-roles-file" defaultJmxRolesFile;
-      defaultText = "generated configuration file";
-      example = "/var/lib/cassandra/jmx.password";
-      description = ''
-        Specify your own jmx roles file.
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = (cfg.listenAddress == null) != (cfg.listenInterface == null);
-        message = "You have to set either listenAddress or listenInterface";
-      }
-      {
-        assertion = (cfg.rpcAddress == null) != (cfg.rpcInterface == null);
-        message = "You have to set either rpcAddress or rpcInterface";
-      }
-      {
-        assertion = (cfg.maxHeapSize == null) == (cfg.heapNewSize == null);
-        message = "If you set either of maxHeapSize or heapNewSize you have to set both";
-      }
-      {
-        assertion = cfg.remoteJmx -> cfg.jmxRolesFile != null;
-        message = ''
-          If you want JMX available remotely you need to set a password using
-          <literal>jmxRoles</literal>.
-        '';
-      }
-    ];
-    users = mkIf (cfg.user == defaultUser) {
-      users.${defaultUser} = {
-        group = cfg.group;
-        home = cfg.homeDir;
-        createHome = true;
-        uid = config.ids.uids.cassandra;
-        description = "Cassandra service user";
-      };
-      groups.${defaultUser}.gid = config.ids.gids.cassandra;
-    };
-
-    systemd.services.cassandra = {
-      description = "Apache Cassandra service";
-      after = [ "network.target" ];
-      environment = commonEnv // {
-        JVM_OPTS = builtins.concatStringsSep " " fullJvmOptions;
-        MAX_HEAP_SIZE = toString cfg.maxHeapSize;
-        HEAP_NEWSIZE = toString cfg.heapNewSize;
-        MALLOC_ARENA_MAX = toString cfg.mallocArenaMax;
-        LOCAL_JMX = lib.boolToYesNo (!cfg.remoteJmx);
-        JMX_PORT = toString cfg.jmxPort;
-      };
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${cfg.package}/bin/cassandra -f";
-        SuccessExitStatus = 143;
-      };
-    };
-
-    systemd.services.cassandra-full-repair = {
-      description = "Perform a full repair on this Cassandra node";
-      after = [ "cassandra.service" ];
-      requires = [ "cassandra.service" ];
-      environment = commonEnv;
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = concatStringsSep " " (
-          [
-            "${cfg.package}/bin/nodetool"
-            "repair"
-            "--full"
-          ]
-          ++ cfg.fullRepairOptions
-        );
-      };
-    };
-
-    systemd.timers.cassandra-full-repair = mkIf (cfg.fullRepairInterval != null) {
-      description = "Schedule full repairs on Cassandra";
-      wantedBy = [ "timers.target" ];
-      timerConfig = {
-        OnBootSec = cfg.fullRepairInterval;
-        OnUnitActiveSec = cfg.fullRepairInterval;
-        Persistent = true;
-      };
-    };
-
-    systemd.services.cassandra-incremental-repair = {
-      description = "Perform an incremental repair on this cassandra node.";
-      after = [ "cassandra.service" ];
-      requires = [ "cassandra.service" ];
-      environment = commonEnv;
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = concatStringsSep " " (
-          [
-            "${cfg.package}/bin/nodetool"
-            "repair"
-          ]
-          ++ cfg.incrementalRepairOptions
-        );
-      };
-    };
-
-    systemd.timers.cassandra-incremental-repair = mkIf (cfg.incrementalRepairInterval != null) {
-      description = "Schedule incremental repairs on Cassandra";
-      wantedBy = [ "timers.target" ];
-      timerConfig = {
-        OnBootSec = cfg.incrementalRepairInterval;
-        OnUnitActiveSec = cfg.incrementalRepairInterval;
-        Persistent = true;
-      };
-    };
-  };
-
-  meta.maintainers = with lib.maintainers; [ roberth ];
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9a1cdec2cc76..1543403977e3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -317,10 +317,6 @@ in
   calibre-server = import ./calibre-server.nix { inherit pkgs runTest; };
   calibre-web = runTest ./calibre-web.nix;
   canaille = runTest ./canaille.nix;
-  cassandra = runTest {
-    imports = [ ./cassandra.nix ];
-    _module.args.getPackage = pkgs: pkgs.cassandra;
-  };
   castopod = runTest ./castopod.nix;
   centrifugo = runTest ./centrifugo.nix;
   ceph-multi-node = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node.nix;
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
deleted file mode 100644
index ab6e5730fe4b..000000000000
--- a/nixos/tests/cassandra.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{
-  pkgs,
-  lib,
-  getPackage ? pkgs: pkgs.cassandra_4,
-  ...
-}:
-let
-  testPackage = getPackage pkgs;
-  clusterName = "NixOS Automated-Test Cluster";
-  testRemoteAuth = lib.versionAtLeast testPackage.version "3.11";
-  jmxRoles = [
-    {
-      username = "me";
-      password = "password";
-    }
-  ];
-  jmxRolesFile = ./cassandra-jmx-roles;
-  jmxAuthArgs = "-u ${(builtins.elemAt jmxRoles 0).username} -pw ${(builtins.elemAt jmxRoles 0).password}";
-  jmxPort = 7200; # Non-standard port so it doesn't accidentally work
-  jmxPortStr = toString jmxPort;
-
-  # Would usually be assigned to 512M.
-  # Set it to a different value, so that we can check whether our config
-  # actually changes it.
-  numMaxHeapSize = "400";
-  getHeapLimitCommand = ''
-    nodetool info -p ${jmxPortStr} | grep "^Heap Memory" | awk '{print $NF}'
-  '';
-  checkHeapLimitCommand = pkgs.writeShellScript "check-heap-limit.sh" ''
-    [ 1 -eq "$(echo "$(${getHeapLimitCommand}) < ${numMaxHeapSize}" | ${pkgs.bc}/bin/bc)" ]
-  '';
-
-  cassandraCfg = pkgs: ipAddress: {
-    enable = true;
-    inherit clusterName;
-    listenAddress = ipAddress;
-    rpcAddress = ipAddress;
-    seedAddresses = [ "192.168.1.1" ];
-    package = getPackage pkgs;
-    maxHeapSize = "${numMaxHeapSize}M";
-    heapNewSize = "100M";
-    inherit jmxPort;
-  };
-  nodeCfg =
-    ipAddress: extra:
-    { pkgs, config, ... }:
-    rec {
-      environment.systemPackages = [ (getPackage pkgs) ];
-      networking = {
-        firewall.allowedTCPPorts = [
-          7000
-          9042
-          services.cassandra.jmxPort
-        ];
-        useDHCP = false;
-        interfaces.eth1.ipv4.addresses = pkgs.lib.mkOverride 0 [
-          {
-            address = ipAddress;
-            prefixLength = 24;
-          }
-        ];
-      };
-      services.cassandra = cassandraCfg pkgs ipAddress // extra;
-    };
-in
-{
-  name = "cassandra-${testPackage.version}";
-  meta = {
-    maintainers = with lib.maintainers; [ johnazoidberg ];
-  };
-
-  nodes = {
-    cass0 = nodeCfg "192.168.1.1" { };
-    cass1 = nodeCfg "192.168.1.2" (
-      lib.optionalAttrs testRemoteAuth {
-        inherit jmxRoles;
-        remoteJmx = true;
-      }
-    );
-    cass2 = nodeCfg "192.168.1.3" { jvmOpts = [ "-Dcassandra.replace_address=cass1" ]; };
-  };
-
-  testScript = ''
-    # Check configuration
-    with subtest("Timers exist"):
-        cass0.succeed("systemctl list-timers | grep cassandra-full-repair.timer")
-        cass0.succeed("systemctl list-timers | grep cassandra-incremental-repair.timer")
-
-    with subtest("Can connect via cqlsh"):
-        cass0.wait_for_unit("cassandra.service")
-        cass0.wait_until_succeeds("nc -z cass0 9042")
-        cass0.succeed("echo 'show version;' | cqlsh cass0")
-
-    with subtest("Nodetool is operational"):
-        cass0.wait_for_unit("cassandra.service")
-        cass0.wait_until_succeeds("nc -z localhost ${jmxPortStr}")
-        cass0.succeed("nodetool status -p ${jmxPortStr} --resolve-ip | egrep '^UN[[:space:]]+cass0'")
-
-    with subtest("Cluster name was set"):
-        cass0.wait_for_unit("cassandra.service")
-        cass0.wait_until_succeeds("nc -z localhost ${jmxPortStr}")
-        cass0.wait_until_succeeds(
-            "nodetool describecluster -p ${jmxPortStr} | grep 'Name: ${clusterName}'"
-        )
-
-    with subtest("Heap limit set correctly"):
-        # Nodetool takes a while until it can display info
-        cass0.wait_until_succeeds("nodetool info -p ${jmxPortStr}")
-        cass0.succeed("${checkHeapLimitCommand}")
-
-    # Check cluster interaction
-    with subtest("Bring up cluster"):
-        cass1.wait_for_unit("cassandra.service")
-        cass1.wait_until_succeeds(
-            "nodetool -p ${jmxPortStr} ${jmxAuthArgs} status | egrep -c '^UN' | grep 2"
-        )
-        cass0.succeed("nodetool status -p ${jmxPortStr} --resolve-ip | egrep '^UN[[:space:]]+cass1'")
-  ''
-  + lib.optionalString testRemoteAuth ''
-    with subtest("Remote authenticated jmx"):
-        # Doesn't work if not enabled
-        cass0.wait_until_succeeds("nc -z localhost ${jmxPortStr}")
-        cass1.fail("nc -z 192.168.1.1 ${jmxPortStr}")
-        cass1.fail("nodetool -p ${jmxPortStr} -h 192.168.1.1 status")
-
-        # Works if enabled
-        cass1.wait_until_succeeds("nc -z localhost ${jmxPortStr}")
-        cass0.succeed("nodetool -p ${jmxPortStr} -h 192.168.1.2 ${jmxAuthArgs} status")
-  ''
-  + ''
-    with subtest("Break and fix node"):
-        cass1.block()
-        cass0.wait_until_succeeds(
-            "nodetool status -p ${jmxPortStr} --resolve-ip | egrep -c '^DN[[:space:]]+cass1'"
-        )
-        cass0.succeed("nodetool status -p ${jmxPortStr} | egrep -c '^UN'  | grep 1")
-        cass1.unblock()
-        cass1.wait_until_succeeds(
-            "nodetool -p ${jmxPortStr} ${jmxAuthArgs} status | egrep -c '^UN'  | grep 2"
-        )
-        cass0.succeed("nodetool status -p ${jmxPortStr} | egrep -c '^UN'  | grep 2")
-
-    with subtest("Replace crashed node"):
-        cass1.block()  # .crash() waits until it's fully shutdown
-        cass2.start()
-        cass0.wait_until_fails(
-            "nodetool status -p ${jmxPortStr} --resolve-ip | egrep '^UN[[:space:]]+cass1'"
-        )
-
-        cass2.wait_for_unit("cassandra.service")
-        cass0.wait_until_succeeds(
-            "nodetool status -p ${jmxPortStr} --resolve-ip | egrep '^UN[[:space:]]+cass2'"
-        )
-  '';
-
-  passthru = {
-    inherit testPackage;
-  };
-}
diff --git a/pkgs/servers/nosql/cassandra/3.0.json b/pkgs/servers/nosql/cassandra/3.0.json
deleted file mode 100644
index 298270273093..000000000000
--- a/pkgs/servers/nosql/cassandra/3.0.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "version": "3.0.31",
-  "sha256": "sha256-NKElcojNVjAXusDXGlPeFYOzSrS01hZnk0U+1va4EuQ="
-}
diff --git a/pkgs/servers/nosql/cassandra/3.0.nix b/pkgs/servers/nosql/cassandra/3.0.nix
deleted file mode 100644
index 29377500337e..000000000000
--- a/pkgs/servers/nosql/cassandra/3.0.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage, lib, ... }@args:
-callPackage ./generic.nix (
-  args
-  // lib.importJSON ./3.0.json
-  // {
-    generation = "3_0";
-  }
-)
diff --git a/pkgs/servers/nosql/cassandra/3.11.json b/pkgs/servers/nosql/cassandra/3.11.json
deleted file mode 100644
index 33fc2c310c43..000000000000
--- a/pkgs/servers/nosql/cassandra/3.11.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "version": "3.11.18",
-  "sha256": "sha256-eb9+d1nVQ1mMKY9+O0f1gIIlpxQ8FYQeAU4/Msad5Ro="
-}
diff --git a/pkgs/servers/nosql/cassandra/3.11.nix b/pkgs/servers/nosql/cassandra/3.11.nix
deleted file mode 100644
index 90763d44f2da..000000000000
--- a/pkgs/servers/nosql/cassandra/3.11.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ callPackage, lib, ... }@args:
-callPackage ./generic.nix (
-  args
-  // lib.importJSON ./3.11.json
-  // {
-    generation = "3_11";
-  }
-)
diff --git a/pkgs/servers/nosql/cassandra/4.json b/pkgs/servers/nosql/cassandra/4.json
deleted file mode 100644
index adff55e01ad1..000000000000
--- a/pkgs/servers/nosql/cassandra/4.json
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  "version": "4.1.8",
-  "sha256": "sha256-jsMCNuHxTzPki3lYQ5QiRw+Y8JtVJ+8FyAfeQpf4lyE="
-}
diff --git a/pkgs/servers/nosql/cassandra/4.nix b/pkgs/servers/nosql/cassandra/4.nix
deleted file mode 100644
index b61e8abbb8e4..000000000000
--- a/pkgs/servers/nosql/cassandra/4.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-# GENERATED BY update.sh
-{ callPackage, lib, ... }@args:
-callPackage ./generic.nix (
-  args
-  // lib.importJSON ./4.json
-  // {
-    generation = "4";
-  }
-)
diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
deleted file mode 100644
index df6c9eb3e08a..000000000000
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  python311Packages,
-  makeWrapper,
-  gawk,
-  bash,
-  getopt,
-  procps,
-  which,
-  jre,
-  nixosTests,
-  # generation is the attribute version suffix such as 4 in pkgs.cassandra_4
-  generation,
-  version,
-  sha256,
-  extraMeta ? { },
-  callPackage,
-  ...
-}:
-
-let
-  libPath = lib.makeLibraryPath [ stdenv.cc.cc ];
-  binPath = lib.makeBinPath [
-    bash
-    getopt
-    gawk
-    which
-    jre
-    procps
-  ];
-in
-
-stdenv.mkDerivation rec {
-  pname = "cassandra";
-  inherit version;
-
-  src = fetchurl {
-    inherit sha256;
-    url = "mirror://apache/cassandra/${version}/apache-cassandra-${version}-bin.tar.gz";
-  };
-
-  pythonPath = with python311Packages; [ cassandra-driver ];
-
-  nativeBuildInputs = [ python311Packages.wrapPython ];
-
-  buildInputs = [ python311Packages.python ] ++ pythonPath;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    mv * $out
-
-    # Clean up documentation.
-    mkdir -p $out/share/doc/${pname}-${version}
-    mv $out/CHANGES.txt \
-       $out/LICENSE.txt \
-       $out/NEWS.txt \
-       $out/NOTICE.txt \
-       $out/share/doc/${pname}-${version}
-
-    if [[ -d $out/doc ]]; then
-      mv "$out/doc/"* $out/share/doc/${pname}-${version}
-      rmdir $out/doc
-    fi
-
-
-    for cmd in bin/cassandra \
-               bin/nodetool \
-               bin/sstablekeys \
-               bin/sstableloader \
-               bin/sstablescrub \
-               bin/sstableupgrade \
-               bin/sstableutil \
-               bin/sstableverify; do
-      # Check if file exists because some don't exist across all versions
-      if [ -f $out/$cmd ]; then
-        wrapProgram $out/bin/$(basename "$cmd") \
-          --suffix-each LD_LIBRARY_PATH : ${libPath} \
-          --prefix PATH : ${binPath} \
-          --set JAVA_HOME ${jre}
-      fi
-    done
-
-    for cmd in tools/bin/cassandra-stress \
-               tools/bin/cassandra-stressd \
-               tools/bin/sstabledump \
-               tools/bin/sstableexpiredblockers \
-               tools/bin/sstablelevelreset \
-               tools/bin/sstablemetadata \
-               tools/bin/sstableofflinerelevel \
-               tools/bin/sstablerepairedset \
-               tools/bin/sstablesplit \
-               tools/bin/token-generator; do
-      # Check if file exists because some don't exist across all versions
-      if [ -f $out/$cmd ]; then
-        makeWrapper $out/$cmd $out/bin/$(basename "$cmd") \
-          --suffix-each LD_LIBRARY_PATH : ${libPath} \
-          --prefix PATH : ${binPath} \
-          --set JAVA_HOME ${jre}
-      fi
-    done
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    # Remove cassandra bash script wrapper.
-    # The wrapper searches for a suitable python version and is not necessary with Nix.
-    rm $out/bin/cqlsh
-    # Make "cqlsh.py" accessible by invoking "cqlsh"
-    ln -s $out/bin/cqlsh.py $out/bin/cqlsh
-    wrapPythonPrograms
-  '';
-
-  passthru = {
-    tests =
-      let
-        test = nixosTests."cassandra_${generation}";
-      in
-      {
-        nixos =
-          assert test.testPackage.version == version;
-          test;
-      };
-
-    updateScript = callPackage ./update-script.nix { inherit generation; };
-  };
-
-  meta =
-
-    {
-      homepage = "https://cassandra.apache.org/";
-      description = "Massively scalable open source NoSQL database";
-      platforms = lib.platforms.unix;
-      license = lib.licenses.asl20;
-      sourceProvenance = with lib.sourceTypes; [
-        binaryBytecode
-        binaryNativeCode # bundled dependency libsigar
-      ];
-      maintainers = [ lib.maintainers.roberth ];
-    }
-    // extraMeta;
-}
diff --git a/pkgs/servers/nosql/cassandra/update-script.nix b/pkgs/servers/nosql/cassandra/update-script.nix
deleted file mode 100644
index 4cbcbe12861e..000000000000
--- a/pkgs/servers/nosql/cassandra/update-script.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  git,
-  lib,
-  runtimeShell,
-  writeScript,
-  generation,
-  gnupg,
-}:
-let
-  inherit (lib) makeBinPath;
-  filename = lib.strings.replaceStrings [ "_" ] [ "." ] generation + ".json";
-  regex = lib.strings.replaceStrings [ "_" ] [ "[.]" ] generation;
-in
-writeScript "update-cassandra_${generation}" ''
-  #!${runtimeShell}
-  set -eux -o pipefail
-  test -d pkgs -a -d nixos -a -d lib || {
-    echo >&2 "$0 expects to be run in a nixpkgs checkout"
-    exit 1
-  }
-  cd pkgs/servers/nosql/cassandra
-  PATH="${
-    makeBinPath [
-      git
-      gnupg
-    ]
-  }:$PATH"
-
-  tmp="$(mktemp -d)"
-  cleanup() {
-    rm -rf "$tmp"
-  }
-  trap cleanup EXIT
-
-  # get numeric-only versions, sort them latest first
-  git ls-remote --tags https://github.com/apache/cassandra \
-    | awk '{ if (match($0, /refs.tags.cassandra-([0-9.]*)$/, m)) print m[1] }' \
-    | sort -V \
-    | tac >$tmp/versions
-
-  version="$(grep -E '^${regex}' <$tmp/versions | head -n 1)"
-  path="cassandra/$version/apache-cassandra-$version-bin.tar.gz"
-  curl "https://downloads.apache.org/$path" >$tmp/src.tar.gz
-  curl "https://downloads.apache.org/$path.asc" >$tmp/src.tar.gz.asc
-
-  # See https://downloads.apache.org/cassandra/KEYS
-  # Make sure that any new key corresponds to someone on the project
-  for key in A4C465FEA0C552561A392A61E91335D77E3E87CB; do
-    gpg --trustdb-name "$tmp/trust.db" --batch --recv-keys "$key"
-    echo "$key:5:" | gpg --trustdb-name "$tmp/trust.db" --batch --import-ownertrust
-  done
-  gpg --trustdb-name "$tmp/trust.db" --batch --verify --trust-model direct $tmp/src.tar.gz.asc $tmp/src.tar.gz
-
-  hash="$(nix-prefetch-url "file://$tmp/src.tar.gz")"
-  cat >${filename} <<EOF
-  {
-    "version": "$version",
-    "sha256": "$hash"
-  }
-  EOF
-''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b35874eec9ab..d7a7be3ebd81 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -421,6 +421,8 @@ mapAliases {
   cargonode = throw "'cargonode' has been removed due to lack of upstream maintenance"; # Added 2025-06-18
   carp = throw "'carp' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   cask = throw "'cask' has been renamed to/replaced by 'emacs.pkgs.cask'"; # Converted to throw 2025-10-27
+  cassandra = throw "'cassandra' was removed because it depended on broken packages"; # added 2026-03-26
+  cassandra_4 = cassandra; # added 2026-03-26
   catalyst-browser = throw "'catalyst-browser' has been removed due to a lack of maintenance and not satisfying our security criteria for browsers."; # Added 2025-06-25
   cataract = throw "'cataract' has been removed due to a lack of maintenace"; # Added 2025-08-25
   cataract-unstable = throw "'cataract-unstable' has been removed due to a lack of maintenace"; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1c2f437c098..ba0b4c7b55fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8043,14 +8043,6 @@ with pkgs;
 
   appdaemon = callPackage ../servers/home-assistant/appdaemon.nix { };
 
-  cassandra_4 = callPackage ../servers/nosql/cassandra/4.nix {
-    # Effective Cassandra 4.0.2 there is full Java 11 support
-    #  -- https://cassandra.apache.org/doc/latest/cassandra/new/java11.html
-    jre = pkgs.jdk11_headless;
-    python = python3;
-  };
-  cassandra = cassandra_4;
-
   inherit (callPackages ../servers/asterisk { })
     asterisk
     asterisk-stable
