From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/ovn: init module
Date: Fri, 25 Sep 2026 02:37:42 +0000
Message-ID: <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/647b12cb87c7efa2b4a6d8150166703e5a303e98
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure standalone and Raft databases, northd, colocated relays, and
multiple controller instances, all running as a dedicated user.

Use TLS by default and explicit firewall opt-ins. Keep controller RBAC
and unrestricted database access in separate processes so deployments
can use independent trust authorities.

Include deployment examples and VM tests for connectivity,
authorization, restart recovery, multiple controllers, and
Raft failover.

Assisted-by: Codex, gpt-5.6-sol high
---
 nixos/doc/manual/redirects.json          |  12 +
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/virtualisation/ovn.md      | 277 ++++++++
 nixos/modules/virtualisation/ovn.nix     | 783 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                |   5 +
 nixos/tests/ovn/basic.nix                | 227 +++++++
 nixos/tests/ovn/common.nix               |  66 ++
 nixos/tests/ovn/multiple-controllers.nix | 169 +++++
 nixos/tests/ovn/raft.nix                 | 240 +++++++
 pkgs/by-name/ov/ovn/package.nix          |  10 +-
 10 files changed, 1788 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/virtualisation/ovn.md
 create mode 100644 nixos/modules/virtualisation/ovn.nix
 create mode 100644 nixos/tests/ovn/basic.nix
 create mode 100644 nixos/tests/ovn/common.nix
 create mode 100644 nixos/tests/ovn/multiple-controllers.nix
 create mode 100644 nixos/tests/ovn/raft.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 47c42a300379..3ff97f97b32d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,16 @@
 {
+  "module-services-ovn": [
+    "index.html#module-services-ovn"
+  ],
+  "module-services-ovn-standalone": [
+    "index.html#module-services-ovn-standalone"
+  ],
+  "module-services-ovn-raft": [
+    "index.html#module-services-ovn-raft"
+  ],
+  "module-services-ovn-controller": [
+    "index.html#module-services-ovn-controller"
+  ],
   "module-services-netbird-relay": [
     "index.html#module-services-netbird-relay"
   ],
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c12e7246dcf9..7796f9eafdfd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2111,6 +2111,7 @@
   ./virtualisation/oci-options.nix
   ./virtualisation/openstack-options.nix
   ./virtualisation/openvswitch.nix
+  ./virtualisation/ovn.nix
   ./virtualisation/parallels-guest.nix
   ./virtualisation/podman/default.nix
   ./virtualisation/qemu-firmware.nix
diff --git a/nixos/modules/virtualisation/ovn.md b/nixos/modules/virtualisation/ovn.md
new file mode 100644
index 000000000000..9764cf3b8d1e
--- /dev/null
+++ b/nixos/modules/virtualisation/ovn.md
@@ -0,0 +1,277 @@
+# OVN {#module-services-ovn}
+
+[OVN](https://www.ovn.org/) builds logical switches and routers on top of
+Open vSwitch. A central control plane stores the logical topology and turns it
+into per-chassis instructions. An `ovn-controller` on each chassis then
+programs its local Open vSwitch datapath.
+
+The NixOS module models each OVN component independently:
+
+- `services.ovn.northbound` runs the northbound database.
+- `services.ovn.southbound` runs the southbound database.
+- `services.ovn.relay` serves chassis connections through a relay of the local
+  southbound database, with its own TLS credentials and trust store.
+- `services.ovn.northd` translates the northbound topology into southbound
+  instructions.
+- `services.ovn.controller` runs one or more chassis controllers against the
+  host's Open vSwitch database.
+
+This separation is useful because central databases normally run on a small
+set of control-plane nodes, while controllers run wherever workloads attach to
+logical networks. The module supports standalone and Raft central databases
+and colocated southbound relays. Remote relay sources and OVN interconnection
+are not modeled.
+
+## Standalone control plane {#module-services-ovn-standalone}
+
+The smallest deployment runs both databases and `ovn-northd` on one host.
+They communicate through local Unix sockets, so this deployment does not need
+network listeners or firewall changes.
+
+```nix
+{
+  services.ovn = {
+    northbound.enable = true;
+    southbound.enable = true;
+    northd.enable = true;
+  };
+}
+```
+
+## Network access and trust {#module-services-ovn-network}
+
+Network listeners and Raft connections use TLS by default and require `tls`
+credentials. The transport is called `ssl` in OVSDB connection strings.
+Ports remain closed in the NixOS firewall unless explicitly opened with
+`listeners.<name>.openFirewall` or `raft.openFirewall`.
+
+Southbound listeners use OVN's restricted `ovn-controller` RBAC role by
+default. RBAC identifies each controller by its client certificate's common
+name, which must match `chassisName`. Administrative clients and `ovn-northd`
+need unrestricted access, selected by `role = null` on a southbound listener.
+
+All listeners in one database server share its TLS trust store. Different
+client certificates do not isolate their privileges: a controller whose
+certificate is trusted by an unrestricted endpoint can connect there and
+bypass RBAC. The module therefore rejects restricted and unrestricted
+network listeners in the same server.
+
+To serve both kinds of client, enable `services.ovn.relay` alongside the
+southbound database. The relay connects to the database's local Unix socket
+and provides restricted network access for controllers. Put unrestricted
+network listeners on the database itself. Local administrative access remains
+available through the database's Unix socket, protected by filesystem
+permissions.
+
+Provision independent CAs for the two trust domains:
+
+- The control-plane CA signs database, `ovn-northd`, and administrative client
+  certificates. Database listeners and Raft connections use this trust store.
+- The chassis CA signs relay and controller certificates. Only the relay
+  trusts chassis clients; the databases must not trust this CA or a shared
+  root that would also authenticate chassis certificates.
+
+The module does not verify CA separation. Different certificate files, leaf
+certificates, or intermediate CAs alone do not establish this boundary if the
+database still trusts chassis certificates.
+
+Provision TLS files outside the Nix store, make them readable by the `ovn`
+user, and restrict access to private keys. The module does not generate or
+distribute certificates.
+
+Listener attribute names such as `main`, `controller`, and `administration`
+are arbitrary Nix-side identifiers. The values define the actual address,
+port, transport, and RBAC role.
+
+For example, a remote `ovn-northd` can connect to independent northbound and
+southbound clusters:
+
+```nix
+{
+  services.ovn.northd = {
+    enable = true;
+    northbound = "ssl:nb1:6641,ssl:nb2:6641,ssl:nb3:6641";
+    southbound = "ssl:sb1:16642,ssl:sb2:16642,ssl:sb3:16642";
+    tls = {
+      privateKey = "/run/credentials/ovn/northd.key";
+      certificate = "/run/credentials/ovn/northd.crt";
+      caCertificate = "/run/credentials/ovn/control-plane-ca.crt";
+    };
+  };
+}
+```
+
+Multiple `ovn-northd` instances connected to the same databases automatically
+operate as one active instance and hot standbys. Southbound listeners used by
+`ovn-northd` must grant unrestricted access.
+
+## Raft control plane {#module-services-ovn-raft}
+
+For high availability, configure both databases as Raft members. Exactly one
+node creates each new cluster; the other nodes join it. Bootstrap settings are
+only used when the local database does not yet exist.
+
+```nix
+let
+  controlPlaneTls = {
+    privateKey = "/run/credentials/ovn/control-plane.key";
+    certificate = "/run/credentials/ovn/control-plane.crt";
+    caCertificate = "/run/credentials/ovn/control-plane-ca.crt";
+  };
+  chassisTls = {
+    privateKey = "/run/credentials/ovn/relay.key";
+    certificate = "/run/credentials/ovn/relay.crt";
+    caCertificate = "/run/credentials/ovn/chassis-ca.crt";
+  };
+  raft = {
+    localAddress = "192.0.2.12";
+    openFirewall = true;
+    bootstrap = {
+      mode = "join";
+      address = "192.0.2.11";
+    };
+  };
+in
+{
+  services.ovn = {
+    northbound = {
+      enable = true;
+      mode = "raft";
+      inherit raft;
+      tls = controlPlaneTls;
+      listeners.northd.openFirewall = true;
+    };
+
+    southbound = {
+      enable = true;
+      mode = "raft";
+      inherit raft;
+      tls = controlPlaneTls;
+      listeners.northd = {
+        port = 16642;
+        role = null;
+        openFirewall = true;
+      };
+    };
+
+    relay = {
+      enable = true;
+      tls = chassisTls;
+      listeners.controllers.openFirewall = true;
+    };
+
+    northd = {
+      enable = true;
+      tls = controlPlaneTls;
+      northbound = "ssl:192.0.2.11:6641,ssl:192.0.2.12:6641,ssl:192.0.2.13:6641";
+      southbound = "ssl:192.0.2.11:16642,ssl:192.0.2.12:16642,ssl:192.0.2.13:16642";
+    };
+  };
+}
+```
+
+Configure `bootstrap.mode = "create"` and omit `address` on the first
+member. A three-node cluster can lose one member while retaining quorum; place
+the members on independent failure domains. Each member uses its own
+control-plane and relay certificates, signed by the respective CAs. Raft
+traffic uses the database's `tls` credentials.
+
+Give `ovn-northd` all database endpoints so it can reconnect when a member is
+unavailable or no longer the leader. This is needed even when `ovn-northd`
+runs on a database node: the northbound and southbound leaders may be on
+different hosts. Give controllers all relay endpoints, on port 6642 in this
+example. Each relay follows its local southbound database and reconnects if
+that database restarts.
+
+Raft membership is persistent cluster state and is not derived from enabled
+NixOS services. Disabling a database service does not remove its member. For a
+planned removal, run `cluster/leave` through `ovn-appctl` for both databases
+before disabling them; use `cluster/kick` from a healthy member if the old
+member is unavailable. A removed member must be initialized again before it
+can rejoin.
+
+## Chassis controllers {#module-services-ovn-controller}
+
+Controller settings use the names documented by `ovn-controller(8)`. The
+module writes them to the local `Open_vSwitch.external_ids` map and appends the
+chassis name, which is OVN's convention for running multiple controllers
+against one Open vSwitch database.
+
+```nix
+{
+  services.ovn.controller = {
+    enable = true;
+    openFirewall = true;
+
+    settings = {
+      "ovn-remote-probe-interval" = "5000";
+    };
+
+    instances.default = {
+      chassisName = "compute-1";
+      encapsulation = {
+        ips = [ "192.0.2.21" ];
+      };
+      settings = {
+        "ovn-remote" = "ssl:192.0.2.11:6642,ssl:192.0.2.12:6642,ssl:192.0.2.13:6642";
+        "ovn-bridge" = "br-int";
+        "ovn-bridge-mappings" = "provider:br-provider";
+      };
+      tls = {
+        privateKey = "/run/credentials/ovn/compute-1.key";
+        certificate = "/run/credentials/ovn/compute-1.crt";
+        caCertificate = "/run/credentials/ovn/chassis-ca.crt";
+      };
+    };
+  };
+}
+```
+
+Controller-level `settings` are host-global OVN defaults. The OVN module
+contributes them to `virtualisation.vswitch.externalIds`, and the Open vSwitch
+module writes the merged declarations to its `Open_vSwitch.external_ids` map.
+Entries not declared through that option are left unchanged.
+
+`openFirewall` opens the standard UDP port for every configured Geneve or
+VXLAN encapsulation type. Tunnel ports customized through the southbound
+database must be opened separately.
+
+Each instance's `encapsulation` is rendered to the corresponding
+`ovn-encap-type` and `ovn-encap-ip` external IDs. These two keys therefore
+cannot also be declared through `settings`.
+
+Instance `settings` are different: they are per-controller external IDs. The
+module appends the instance's chassis name to each key before writing it. A
+global external ID and a generated per-controller external ID may not resolve
+to the same key.
+
+`ovn-bridge-mappings` maps OVN physical-network names to Open vSwitch bridges;
+the bridges and their physical ports still need to be created separately.
+
+When several controllers share a host, give every instance a unique chassis
+name and integration bridge. Stateful deployments must also give them
+non-overlapping `ct-zone-range` values:
+
+```nix
+{
+  services.ovn.controller.instances = {
+    blue = {
+      chassisName = "compute-1-blue";
+      settings = {
+        "ovn-bridge" = "br-int-blue";
+        "ct-zone-range" = "1-30000";
+      };
+    };
+    red = {
+      chassisName = "compute-1-red";
+      settings = {
+        "ovn-bridge" = "br-int-red";
+        "ct-zone-range" = "30001-60000";
+      };
+    };
+  };
+}
+```
+
+The shortened example omits the remote, encapsulation, and TLS settings that
+each instance normally also needs.
diff --git a/nixos/modules/virtualisation/ovn.nix b/nixos/modules/virtualisation/ovn.nix
new file mode 100644
index 000000000000..9e9c28bb03fa
--- /dev/null
+++ b/nixos/modules/virtualisation/ovn.nix
@@ -0,0 +1,783 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.ovn;
+  inherit (lib) mkOption types;
+
+  runDir = "/run/ovn";
+  stateDir = "/var/lib/ovn";
+  ovnUser = "ovn";
+  ovnGroup = "ovn";
+  jsonFormat = pkgs.formats.json { };
+
+  tlsType = types.submodule {
+    options = {
+      privateKey = mkOption {
+        type = types.externalPath;
+        description = "Absolute path to the PEM private key.";
+      };
+
+      certificate = mkOption {
+        type = types.externalPath;
+        description = "Absolute path to the PEM certificate.";
+      };
+
+      caCertificate = mkOption {
+        type = types.externalPath;
+        description = "Absolute path to the PEM CA certificate.";
+      };
+    };
+  };
+
+  mkListenerType =
+    {
+      defaultPort,
+      southbound ? false,
+    }:
+    types.submodule {
+      options = {
+        address = mkOption {
+          type = types.str;
+          default = "0.0.0.0";
+          description = "Address on which the database server listens.";
+        };
+
+        port = mkOption {
+          type = types.port;
+          default = defaultPort;
+          description = "Port on which the database server listens.";
+        };
+
+        openFirewall = lib.mkEnableOption "opening this listener's port in the firewall";
+
+        transport = mkOption {
+          type = types.enum [
+            "tcp"
+            "ssl"
+          ];
+          default = "ssl";
+          description = "Transport used by this listener.";
+        };
+      }
+      // lib.optionalAttrs southbound {
+        role = mkOption {
+          type = types.nullOr types.nonEmptyStr;
+          default = "ovn-controller";
+          description = ''
+            OVSDB RBAC role assigned to connections accepted by this listener.
+            Set to `null` to leave the role empty and grant unrestricted
+            database access, as required by trusted administrative clients and
+            `ovn-northd`.
+          '';
+        };
+      };
+    };
+
+  mkRaftOptions = clusterPort: {
+    openFirewall = lib.mkEnableOption "opening the local Raft port in the firewall";
+
+    transport = mkOption {
+      type = types.enum [
+        "tcp"
+        "ssl"
+      ];
+      default = "ssl";
+      description = "Transport used for database cluster traffic.";
+    };
+
+    localAddress = mkOption {
+      type = types.nullOr types.nonEmptyStr;
+      default = null;
+      description = "Address advertised by this database cluster member.";
+    };
+
+    localPort = mkOption {
+      type = types.port;
+      default = clusterPort;
+      description = "Port used for database cluster traffic.";
+    };
+
+    bootstrap = {
+      mode = mkOption {
+        type = types.enum [
+          "create"
+          "join"
+        ];
+        default = "create";
+        description = ''
+          Whether to create a new cluster or join an existing member when the
+          local database does not exist.
+        '';
+      };
+
+      address = mkOption {
+        type = types.nullOr types.nonEmptyStr;
+        default = null;
+        description = "Address of an existing member to join.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = clusterPort;
+        description = "Cluster port of the existing member to join.";
+      };
+    };
+  };
+
+  mkDatabaseOptions =
+    {
+      name,
+      clientPort,
+      clusterPort,
+      southbound ? false,
+    }:
+    {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to run the OVN ${name} database.";
+      };
+
+      mode = mkOption {
+        type = types.enum [
+          "standalone"
+          "raft"
+        ];
+        default = "standalone";
+        description = "Database replication mode.";
+      };
+
+      listeners = mkOption {
+        type = types.attrsOf (mkListenerType {
+          defaultPort = clientPort;
+          inherit southbound;
+        });
+        default = { };
+        description = ''
+          Network listeners. The local Unix socket is always enabled. Listener
+          names only identify definitions in the Nix configuration. The `tcp`
+          and `ssl` transports produce the passive OVSDB connection methods
+          `ptcp` and `pssl`, respectively.
+        '';
+      };
+
+      tls = mkOption {
+        type = types.nullOr tlsType;
+        default = null;
+        description = "TLS credentials used by SSL listeners and Raft transport.";
+      };
+
+      raft = mkRaftOptions clusterPort;
+    };
+
+  encapsulationType = types.submodule {
+    options = {
+      types = mkOption {
+        type = types.nonEmptyListOf (
+          types.enum [
+            "geneve"
+            "vxlan"
+          ]
+        );
+        default = [ "geneve" ];
+        description = "Tunnel encapsulation types advertised by this chassis.";
+      };
+
+      ips = mkOption {
+        type = types.nonEmptyListOf types.nonEmptyStr;
+        description = "Tunnel endpoint IP addresses advertised by this chassis.";
+      };
+    };
+  };
+
+  controllerInstanceType = types.submodule {
+    options = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether to run this controller instance.";
+      };
+
+      chassisName = mkOption {
+        type = types.nonEmptyStr;
+        description = "Chassis name advertised by this controller.";
+      };
+
+      encapsulation = mkOption {
+        type = encapsulationType;
+        description = "Tunnel encapsulation advertised by this controller.";
+      };
+
+      settings = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        example = {
+          "ovn-remote" = "ssl:192.0.2.1:6642";
+          "ovn-bridge" = "br-int";
+          "ovn-bridge-mappings" = "provider:br-provider";
+        };
+        description = ''
+          OVN controller settings written to the local Open vSwitch
+          `external_ids` map. Keys use their upstream, unsuffixed names. The
+          module appends the chassis name to every key.
+        '';
+      };
+
+      tls = mkOption {
+        type = types.nullOr tlsType;
+        default = null;
+        description = "TLS credentials used for connections to OVN databases.";
+      };
+    };
+  };
+
+  enabledInstances = lib.filterAttrs (_: instance: instance.enable) cfg.controller.instances;
+  instanceList = lib.attrValues enabledInstances;
+  ovnEnabled =
+    cfg.northbound.enable
+    || cfg.southbound.enable
+    || cfg.relay.enable
+    || cfg.northd.enable
+    || cfg.controller.enable;
+
+  enabledDatabases = lib.filter (database: database.enable) [
+    cfg.northbound
+    cfg.southbound
+  ];
+  enabledServers = enabledDatabases ++ lib.optional cfg.relay.enable cfg.relay;
+
+  encapsulationPorts = {
+    geneve = 6081;
+    vxlan = 4789;
+  };
+
+  controllerFirewallPorts = map (type: encapsulationPorts.${type}) (
+    lib.unique (lib.concatMap (instance: instance.encapsulation.types) instanceList)
+  );
+
+  nativeControllerSettingKeys = [
+    "ovn-encap-ip"
+    "ovn-encap-type"
+  ];
+
+  controllerExternalIds =
+    lib.attrsToList cfg.controller.settings
+    ++ lib.concatMap (
+      instance:
+      [
+        {
+          name = "ovn-encap-ip-${instance.chassisName}";
+          value = lib.concatStringsSep "," instance.encapsulation.ips;
+        }
+        {
+          name = "ovn-encap-type-${instance.chassisName}";
+          value = lib.concatStringsSep "," instance.encapsulation.types;
+        }
+      ]
+      ++ lib.mapAttrsToList (name: value: {
+        name = "${name}-${instance.chassisName}";
+        inherit value;
+      }) instance.settings
+    ) instanceList;
+
+  databaseInfo = {
+    northbound = {
+      shortName = "nb";
+      file = "${stateDir}/ovnnb_db.db";
+      socket = "${runDir}/ovnnb_db.sock";
+      serviceName = "ovn-northbound";
+    };
+    southbound = {
+      shortName = "sb";
+      file = "${stateDir}/ovnsb_db.db";
+      socket = "${runDir}/ovnsb_db.sock";
+      serviceName = "ovn-southbound";
+    };
+  };
+
+  passiveRemote = listener: "p${listener.transport}:${toString listener.port}:${listener.address}";
+
+  listenerRemotes =
+    listeners:
+    lib.listToAttrs (
+      map (listener: {
+        name = passiveRemote listener;
+        value = lib.optionalAttrs ((listener.role or null) != null) {
+          inherit (listener) role;
+        };
+      }) (lib.attrValues listeners)
+    );
+
+  mkDatabaseService =
+    name:
+    let
+      database = cfg.${name};
+      info = databaseInfo.${name};
+      prefix = "db-${info.shortName}";
+      serverConfig = jsonFormat.generate "${info.serviceName}.json" {
+        remotes = {
+          "punix:${info.socket}" = { };
+        }
+        // listenerRemotes database.listeners;
+        databases = {
+          "${info.file}" = { };
+        };
+      };
+      raftArgs = lib.optionals (database.mode == "raft") (
+        [
+          "--${prefix}-cluster-local-addr=${database.raft.localAddress}"
+          "--${prefix}-cluster-local-port=${toString database.raft.localPort}"
+          "--${prefix}-cluster-local-proto=${database.raft.transport}"
+        ]
+        ++ lib.optionals (database.raft.bootstrap.mode == "join") [
+          "--${prefix}-cluster-remote-addr=${database.raft.bootstrap.address}"
+          "--${prefix}-cluster-remote-port=${toString database.raft.bootstrap.port}"
+          "--${prefix}-cluster-remote-proto=${database.raft.transport}"
+        ]
+      );
+      tlsArgs = lib.optionals (database.tls != null) [
+        "--ovn-${info.shortName}-db-ssl-key=${database.tls.privateKey}"
+        "--ovn-${info.shortName}-db-ssl-cert=${database.tls.certificate}"
+        "--ovn-${info.shortName}-db-ssl-ca-cert=${database.tls.caCertificate}"
+      ];
+      ctlArgs = [
+        "--no-monitor"
+        "--${prefix}-config-file=${serverConfig}"
+      ]
+      ++ tlsArgs
+      ++ raftArgs;
+      ovnCtl = "${cfg.package}/share/ovn/scripts/ovn-ctl";
+      startScript = pkgs.writeShellScript "start-${info.serviceName}" ''
+        exec ${ovnCtl} ${lib.escapeShellArgs ctlArgs} start_${info.shortName}_ovsdb
+      '';
+      stopScript = pkgs.writeShellScript "stop-${info.serviceName}" ''
+        exec ${ovnCtl} ${lib.escapeShellArgs ctlArgs} stop_${info.shortName}_ovsdb
+      '';
+    in
+    {
+      description = "OVN ${name} database";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      path = [ config.virtualisation.vswitch.package ];
+      serviceConfig = {
+        User = ovnUser;
+        Group = ovnGroup;
+        Type = "forking";
+        PIDFile = "${runDir}/ovn${info.shortName}_db.pid";
+        ExecStart = startScript;
+        ExecStop = stopScript;
+        Restart = "on-failure";
+        RestartSec = 1;
+        TimeoutStartSec = 120;
+        StateDirectory = "ovn";
+        LogsDirectory = "ovn";
+      };
+      # Raft joiners may start before their bootstrap peer. Keep retrying
+      # instead of entering start-limit-hit during concurrent cluster boots.
+      unitConfig.StartLimitIntervalSec = 0;
+    };
+
+  mkControllerService =
+    name: instance:
+    let
+      tlsArgs = lib.optionals (instance.tls != null) [
+        "--private-key=${instance.tls.privateKey}"
+        "--certificate=${instance.tls.certificate}"
+        "--ca-cert=${instance.tls.caCertificate}"
+      ];
+      args = [
+        "-n"
+        instance.chassisName
+        "--unixctl=${runDir}/ovn-controller-${name}.ctl"
+      ]
+      ++ tlsArgs;
+    in
+    {
+      description = "OVN controller ${name}";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network-online.target"
+        "ovsdb-external-ids.service"
+        # ovs-vswitchd is Type=forking, so this waits for daemonization. The
+        # controller reconnects gracefully if its bridge socket appears later.
+        "ovs-vswitchd.service"
+      ];
+      wants = [ "network-online.target" ];
+      requires = [
+        "ovsdb-external-ids.service"
+        "ovs-vswitchd.service"
+      ];
+      serviceConfig = {
+        User = ovnUser;
+        Group = ovnGroup;
+        # ovn-controller communicates with OVS through its Unix sockets.
+        SupplementaryGroups = [ "openvswitch" ];
+        ExecStart = utils.escapeSystemdExecArgs ([ (lib.getExe' cfg.package "ovn-controller") ] ++ args);
+        Restart = "on-failure";
+        RestartSec = 1;
+      };
+    };
+
+  sslListenerConfigured =
+    database: lib.any (listener: listener.transport == "ssl") (lib.attrValues database.listeners);
+
+in
+{
+  options.services.ovn = {
+    package = lib.mkPackageOption pkgs "ovn" { };
+
+    northbound = mkDatabaseOptions {
+      name = "northbound";
+      clientPort = 6641;
+      clusterPort = 6643;
+    };
+
+    southbound = mkDatabaseOptions {
+      name = "southbound";
+      clientPort = 6642;
+      clusterPort = 6644;
+      southbound = true;
+    };
+
+    relay = {
+      enable = lib.mkEnableOption "a colocated OVN southbound relay for chassis connections";
+
+      listeners = mkOption {
+        type = types.attrsOf (mkListenerType {
+          defaultPort = 6642;
+          southbound = true;
+        });
+        default = { };
+        description = ''
+          Chassis-facing listeners. The relay enforces their RBAC roles before
+          forwarding writes to the local southbound database's Unix socket.
+        '';
+      };
+
+      tls = mkOption {
+        type = types.nullOr tlsType;
+        default = null;
+        description = ''
+          TLS credentials for chassis connections. Configure a chassis CA
+          separate from the control-plane CA trusted by the database servers.
+        '';
+      };
+    };
+
+    northd = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to run `ovn-northd`.";
+      };
+
+      northbound = mkOption {
+        type = types.nonEmptyStr;
+        default = "unix:${databaseInfo.northbound.socket}";
+        description = "Northbound database remote used by `ovn-northd`.";
+      };
+
+      southbound = mkOption {
+        type = types.nonEmptyStr;
+        default = "unix:${databaseInfo.southbound.socket}";
+        description = "Southbound database remote used by `ovn-northd`.";
+      };
+
+      tls = mkOption {
+        type = types.nullOr tlsType;
+        default = null;
+        description = "TLS credentials used for SSL database remotes.";
+      };
+    };
+
+    controller = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to run configured OVN controller instances.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to open the standard UDP ports for the configured Geneve
+          and VXLAN encapsulation types in the firewall. Custom tunnel ports
+          must be opened separately.
+        '';
+      };
+
+      settings = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        description = ''
+          Host-global OVN controller settings written to the local Open
+          vSwitch `external_ids` map. Keys use their upstream names.
+        '';
+      };
+
+      instances = mkOption {
+        type = types.attrsOf controllerInstanceType;
+        default = { };
+        description = "OVN controller instances running on this host.";
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    {
+      users = lib.mkIf ovnEnabled {
+        users.${ovnUser} = {
+          isSystemUser = true;
+          group = ovnGroup;
+        };
+        groups.${ovnGroup} = { };
+      };
+
+      systemd.tmpfiles.rules = lib.mkIf ovnEnabled [
+        "d ${runDir} 0750 ${ovnUser} ${ovnGroup} -"
+      ];
+
+      networking.firewall.allowedTCPPorts = lib.unique (
+        lib.concatMap (
+          server:
+          map (listener: listener.port) (
+            lib.filter (listener: listener.openFirewall) (lib.attrValues server.listeners)
+          )
+        ) enabledServers
+        ++ map (database: database.raft.localPort) (
+          lib.filter (database: database.mode == "raft" && database.raft.openFirewall) enabledDatabases
+        )
+      );
+
+      assertions =
+        let
+          southboundServers = lib.filter (server: server.enable) [
+            cfg.southbound
+            cfg.relay
+          ];
+          chassisNames = map (instance: instance.chassisName) instanceList;
+          integrationBridges = map (instance: instance.settings."ovn-bridge" or null) instanceList;
+          externalIdKeys = map (setting: setting.name) controllerExternalIds;
+          listenerTargets = database: map passiveRemote (lib.attrValues database.listeners);
+        in
+        [
+          {
+            assertion = cfg.relay.enable -> cfg.southbound.enable;
+            message = "The OVN relay requires the local southbound database.";
+          }
+          {
+            assertion = lib.all (
+              database: database.mode == "raft" -> database.raft.localAddress != null
+            ) enabledDatabases;
+            message = "OVN Raft databases require raft.localAddress.";
+          }
+          {
+            assertion = lib.all (
+              database:
+              (database.mode == "raft" && database.raft.bootstrap.mode == "join")
+              -> database.raft.bootstrap.address != null
+            ) enabledDatabases;
+            message = "OVN Raft databases in join mode require raft.bootstrap.address.";
+          }
+          {
+            assertion = lib.all (server: sslListenerConfigured server -> server.tls != null) enabledServers;
+            message = "OVN SSL listeners require TLS credentials.";
+          }
+          {
+            assertion = lib.all (server: lib.allUnique (listenerTargets server)) enabledServers;
+            message = "OVN database listeners must use distinct connection methods.";
+          }
+          {
+            assertion = lib.all (
+              database: (database.mode == "raft" && database.raft.transport == "ssl") -> database.tls != null
+            ) enabledDatabases;
+            message = "OVN Raft databases using SSL require TLS credentials.";
+          }
+          {
+            assertion = lib.all (
+              server:
+              lib.all (listener: listener.role != null -> listener.transport == "ssl") (
+                lib.attrValues server.listeners
+              )
+            ) southboundServers;
+            message = ''
+              OVN southbound listeners with an RBAC role must use SSL because
+              RBAC authenticates clients by their certificate common name.
+            '';
+          }
+          {
+            assertion = lib.all (
+              server:
+              let
+                listeners = lib.attrValues server.listeners;
+              in
+              !(
+                lib.any (listener: listener.role == null) listeners
+                && lib.any (listener: listener.role != null) listeners
+              )
+            ) southboundServers;
+            message = ''
+              OVN restricted and unrestricted listeners must use separate servers.
+              Use a colocated relay with a separate chassis CA.
+            '';
+          }
+          {
+            assertion = cfg.controller.enable -> lib.allUnique chassisNames;
+            message = "OVN controller chassis names must be unique.";
+          }
+          {
+            assertion =
+              cfg.controller.enable
+              -> lib.all (
+                settings: lib.intersectLists nativeControllerSettingKeys (lib.attrNames settings) == [ ]
+              ) ([ cfg.controller.settings ] ++ map (instance: instance.settings) instanceList);
+            message = ''
+              OVN controller settings may not contain ${lib.concatStringsSep ", " nativeControllerSettingKeys};
+              use the native encapsulation option instead.
+            '';
+          }
+          {
+            assertion =
+              cfg.controller.enable
+              -> lib.all (instance: !(builtins.hasAttr "system-id" instance.settings)) instanceList;
+            message = "OVN controller settings may not contain system-id.";
+          }
+          {
+            assertion = cfg.controller.enable -> lib.allUnique externalIdKeys;
+            message = ''
+              OVN controller Open vSwitch external IDs and generated
+              per-controller external IDs must not use the same key.
+            '';
+          }
+          {
+            assertion =
+              cfg.controller.enable
+              -> (
+                lib.length instanceList <= 1
+                || (lib.all (bridge: bridge != null) integrationBridges && lib.allUnique integrationBridges)
+              );
+            message = "Co-hosted OVN controllers require distinct ovn-bridge settings.";
+          }
+          {
+            assertion =
+              cfg.controller.enable
+              -> lib.all (
+                instance: lib.hasInfix "ssl:" (instance.settings."ovn-remote" or "") -> instance.tls != null
+              ) instanceList;
+            message = "OVN controllers using SSL remotes require TLS credentials.";
+          }
+          {
+            assertion =
+              (
+                cfg.northd.enable
+                && (lib.hasInfix "ssl:" cfg.northd.northbound || lib.hasInfix "ssl:" cfg.northd.southbound)
+              )
+              -> cfg.northd.tls != null;
+            message = "ovn-northd using SSL remotes requires TLS credentials.";
+          }
+        ];
+    }
+
+    (lib.mkIf (cfg.northbound.enable || cfg.southbound.enable || cfg.northd.enable) {
+      environment.systemPackages = [ cfg.package ];
+
+      systemd.services =
+        lib.optionalAttrs cfg.northbound.enable {
+          ovn-northbound = mkDatabaseService "northbound";
+        }
+        // lib.optionalAttrs cfg.southbound.enable {
+          ovn-southbound = mkDatabaseService "southbound";
+        }
+        // lib.optionalAttrs cfg.northd.enable {
+          ovn-northd = {
+            description = "OVN central control daemon";
+            wantedBy = [ "multi-user.target" ];
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            serviceConfig = {
+              User = ovnUser;
+              Group = ovnGroup;
+              ExecStart = utils.escapeSystemdExecArgs (
+                [ (lib.getExe' cfg.package "ovn-northd") ]
+                ++ [
+                  "--ovnnb-db=${cfg.northd.northbound}"
+                  "--ovnsb-db=${cfg.northd.southbound}"
+                  "--unixctl=${runDir}/ovn-northd.ctl"
+                ]
+                ++ lib.optionals (cfg.northd.tls != null) [
+                  "--private-key=${cfg.northd.tls.privateKey}"
+                  "--certificate=${cfg.northd.tls.certificate}"
+                  "--ca-cert=${cfg.northd.tls.caCertificate}"
+                ]
+              );
+              Restart = "on-failure";
+              RestartSec = 1;
+            };
+          };
+        };
+    })
+
+    (lib.mkIf cfg.relay.enable {
+      environment.systemPackages = [ cfg.package ];
+
+      systemd.services.ovn-relay =
+        let
+          serverConfig = jsonFormat.generate "ovn-relay.json" {
+            remotes = listenerRemotes cfg.relay.listeners;
+            databases.OVN_Southbound = {
+              service-model = "relay";
+              source."unix:${databaseInfo.southbound.socket}" = { };
+            };
+          };
+        in
+        {
+          description = "OVN southbound relay";
+          wantedBy = [ "multi-user.target" ];
+          wants = [ "ovn-southbound.service" ];
+          after = [ "ovn-southbound.service" ];
+          serviceConfig = {
+            User = ovnUser;
+            Group = ovnGroup;
+            ExecStart = utils.escapeSystemdExecArgs (
+              [
+                (lib.getExe' config.virtualisation.vswitch.package "ovsdb-server")
+                "--config-file=${serverConfig}"
+                "--unixctl=${runDir}/ovn-relay.ctl"
+              ]
+              ++ lib.optionals (cfg.relay.tls != null) [
+                "--private-key=${cfg.relay.tls.privateKey}"
+                "--certificate=${cfg.relay.tls.certificate}"
+                "--ca-cert=${cfg.relay.tls.caCertificate}"
+              ]
+            );
+            Restart = "on-failure";
+            RestartSec = 1;
+          };
+        };
+    })
+
+    (lib.mkIf cfg.controller.enable {
+      virtualisation.vswitch.enable = true;
+      virtualisation.vswitch.externalIds = builtins.listToAttrs controllerExternalIds;
+      environment.systemPackages = [ cfg.package ];
+      networking.firewall.allowedUDPPorts = lib.mkIf cfg.controller.openFirewall controllerFirewallPorts;
+
+      systemd.services = lib.mapAttrs' (
+        name: instance: lib.nameValuePair "ovn-controller-${name}" (mkControllerService name instance)
+      ) enabledInstances;
+    })
+  ];
+
+  meta = {
+    doc = ./ovn.md;
+    maintainers = pkgs.ovn.meta.maintainers;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0c8a513ba12e..8c3b9acbc900 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1423,6 +1423,11 @@ in
   osrm-backend = runTest ./osrm-backend.nix;
   outline = runTest ./outline.nix;
   overlayfs = runTest ./overlayfs.nix;
+  ovn = {
+    basic = runTest ./ovn/basic.nix;
+    raft = runTest ./ovn/raft.nix;
+    multiple-controllers = runTest ./ovn/multiple-controllers.nix;
+  };
   owi = runTest ./owi.nix;
   owncast = runTest ./owncast.nix;
   oxidized = handleTest ./oxidized.nix { };
diff --git a/nixos/tests/ovn/basic.nix b/nixos/tests/ovn/basic.nix
new file mode 100644
index 000000000000..063b54964f2a
--- /dev/null
+++ b/nixos/tests/ovn/basic.nix
@@ -0,0 +1,227 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  pkgs = config.node.pkgs;
+  common = import ./common.nix { inherit lib pkgs; };
+  certificates = common.mkCertificates {
+    control-plane = [
+      "server"
+      "admin"
+    ];
+    chassis = [
+      "relay"
+      "chassis1"
+      "chassis2"
+    ];
+  };
+  serverTls = common.tlsFor "control-plane" "server";
+  controllerTls = common.tlsFor "chassis";
+in
+{
+  name = "ovn-basic";
+  meta.maintainers = pkgs.ovn.meta.maintainers;
+
+  nodes = {
+    northbound = {
+      imports = [ (common.node certificates "192.168.1.3") ];
+
+      services.ovn.northbound = {
+        enable = true;
+        listeners.client.openFirewall = true;
+        tls = serverTls;
+      };
+    };
+
+    southbound = {
+      imports = [ (common.node certificates "192.168.1.5") ];
+
+      services.ovn = {
+        southbound = {
+          enable = true;
+          tls = serverTls;
+          listeners.administration = {
+            openFirewall = true;
+            port = 16642;
+            role = null;
+          };
+          listeners.closed = {
+            port = 17642;
+            role = null;
+          };
+        };
+        relay = {
+          enable = true;
+          tls = controllerTls "relay";
+          listeners.controllers.openFirewall = true;
+        };
+      };
+    };
+
+    northd = {
+      imports = [ (common.node certificates "192.168.1.4") ];
+
+      services.ovn.northd = {
+        enable = true;
+        northbound = "ssl:192.168.1.3:6641";
+        southbound = "ssl:192.168.1.5:16642";
+        tls = common.tlsFor "control-plane" "admin";
+      };
+    };
+
+    chassis1 = {
+      imports = [ (common.node certificates "192.168.1.1") ];
+
+      services.ovn.controller = {
+        enable = true;
+        openFirewall = true;
+        instances.default = {
+          chassisName = "chassis1";
+          encapsulation = {
+            ips = [ "192.168.1.1" ];
+          };
+          tls = controllerTls "chassis1";
+          settings = {
+            "ovn-remote" = "ssl:192.168.1.5:6642";
+            "ovn-bridge-mappings" = "provider:br-provider";
+          };
+        };
+      };
+    };
+
+    chassis2 = {
+      imports = [ (common.node certificates "192.168.1.2") ];
+
+      services.ovn.controller = {
+        enable = true;
+        openFirewall = true;
+        instances.default = {
+          chassisName = "chassis2";
+          encapsulation = {
+            ips = [ "192.168.1.2" ];
+          };
+          tls = controllerTls "chassis2";
+          settings = {
+            "ovn-remote" = "ssl:192.168.1.5:6642";
+            "ovn-bridge-mappings" = "provider:br-provider";
+          };
+        };
+      };
+    };
+  };
+
+  testScript = # python
+    ''
+      start_all()
+
+      northbound.wait_for_unit("ovn-northbound.service")
+      southbound.wait_for_unit("ovn-southbound.service")
+      southbound.wait_for_unit("ovn-relay.service")
+      northd.wait_for_unit("ovn-northd.service")
+      chassis1.wait_for_unit("ovn-controller-default.service")
+      chassis2.wait_for_unit("ovn-controller-default.service")
+
+      nb = "ovn-nbctl ${common.tlsFlags "control-plane" "admin"} --db=ssl:192.168.1.3:6641"
+      sb_local = "ovn-sbctl --db=unix:/run/ovn/ovnsb_db.sock"
+      admin_tls = "${common.tlsFlags "control-plane" "admin"}"
+      chassis1_tls = "${common.tlsFlags "chassis" "chassis1"}"
+
+      southbound.wait_until_succeeds(f"{sb_local} get Chassis chassis1 name | grep -qx chassis1")
+      southbound.wait_until_succeeds(f"{sb_local} get Chassis chassis2 name | grep -qx chassis2")
+
+      with subtest("overlay connectivity"):
+          northbound.succeed(
+              f"{nb} ls-add overlay",
+              f"{nb} lsp-add overlay port1",
+              f"{nb} lsp-set-addresses port1 '00:00:00:00:00:01 10.0.0.1'",
+              f"{nb} lsp-add overlay port2",
+              f"{nb} lsp-set-addresses port2 '00:00:00:00:00:02 10.0.0.2'",
+          )
+          chassis1.succeed(
+              "ovs-vsctl --may-exist add-port br-int vif1 -- "
+              "set Interface vif1 type=internal external_ids:iface-id=port1",
+              "${pkgs.iproute2}/bin/ip link set vif1 address 00:00:00:00:00:01",
+              "${pkgs.iproute2}/bin/ip addr add 10.0.0.1/24 dev vif1",
+              "${pkgs.iproute2}/bin/ip link set vif1 up",
+          )
+          chassis2.succeed(
+              "ovs-vsctl --may-exist add-port br-int vif2 -- "
+              "set Interface vif2 type=internal external_ids:iface-id=port2",
+              "${pkgs.iproute2}/bin/ip link set vif2 address 00:00:00:00:00:02",
+              "${pkgs.iproute2}/bin/ip addr add 10.0.0.2/24 dev vif2",
+              "${pkgs.iproute2}/bin/ip link set vif2 up",
+          )
+          chassis1.wait_until_succeeds("${pkgs.iputils}/bin/ping -I vif1 -c 1 10.0.0.2", timeout=60)
+          chassis2.wait_until_succeeds("${pkgs.iputils}/bin/ping -I vif2 -c 1 10.0.0.1", timeout=60)
+
+      with subtest("bridge mappings"):
+          chassis1.succeed("ovs-vsctl --may-exist add-br br-provider")
+          chassis2.succeed("ovs-vsctl --may-exist add-br br-provider")
+          southbound.wait_until_succeeds(
+              f"{sb_local} get Chassis chassis1 other_config:ovn-bridge-mappings "
+              "| grep -q provider:br-provider"
+          )
+          southbound.wait_until_succeeds(
+              f"{sb_local} get Chassis chassis2 other_config:ovn-bridge-mappings "
+              "| grep -q provider:br-provider"
+          )
+
+      with subtest("southbound RBAC"):
+          chassis1.succeed(
+              f"ovn-sbctl --timeout=5 --no-leader-only {chassis1_tls} "
+              "--db=ssl:192.168.1.5:6642 list Chassis"
+          )
+          restricted = (
+              f"ovn-sbctl --timeout=5 --no-leader-only {chassis1_tls} "
+              "--db=ssl:192.168.1.5:6642 "
+              "chassis-add rogue geneve 192.0.2.1"
+          )
+          unrestricted = (
+              f"ovn-sbctl {admin_tls} --db=ssl:192.168.1.5:16642 "
+              "chassis-add rogue geneve 192.0.2.1"
+          )
+          chassis1.fail(restricted)
+          northd.succeed(unrestricted)
+          southbound.succeed(f"{sb_local} chassis-del rogue")
+
+      with subtest("chassis credentials cannot authenticate to the database"):
+          admin_endpoint = "--db=ssl:192.168.1.5:16642 list Chassis"
+          chassis1.succeed(f"ovn-sbctl --timeout=5 {admin_tls} {admin_endpoint}")
+          # Trust the database's server certificate so the failure tests the
+          # database rejecting the client, not the client rejecting the server.
+          chassis1.fail(
+              f"ovn-sbctl --timeout=5 {chassis1_tls} "
+              "--ca-cert=${serverTls.caCertificate} "
+              f"{admin_endpoint}"
+          )
+          chassis1.succeed(f"{nb} --timeout=5 list NB_Global")
+          chassis1.fail(
+              f"ovn-nbctl --timeout=5 {chassis1_tls} "
+              "--ca-cert=${serverTls.caCertificate} "
+              "--db=ssl:192.168.1.3:6641 list NB_Global"
+          )
+
+      with subtest("only explicitly opened listeners are reachable"):
+          southbound.succeed(
+              f"ovn-sbctl --timeout=5 {admin_tls} "
+              "--db=ssl:127.0.0.1:17642 list Chassis"
+          )
+          chassis1.fail(
+              f"ovn-sbctl --timeout=5 {admin_tls} "
+              "--db=ssl:192.168.1.5:17642 list Chassis"
+          )
+
+      with subtest("service restart"):
+          northd.succeed("systemctl restart ovn-northd.service")
+          southbound.succeed("systemctl restart ovn-relay.service")
+          chassis1.succeed("systemctl restart ovs-vswitchd.service")
+          chassis1.wait_for_unit("ovs-vswitchd.service")
+          chassis1.succeed("systemctl restart ovn-controller-default.service")
+          northd.wait_for_unit("ovn-northd.service")
+          chassis1.wait_for_unit("ovn-controller-default.service")
+          chassis1.wait_until_succeeds("${pkgs.iputils}/bin/ping -I vif1 -c 1 10.0.0.2", timeout=30)
+    '';
+}
diff --git a/nixos/tests/ovn/common.nix b/nixos/tests/ovn/common.nix
new file mode 100644
index 000000000000..3f54164e41be
--- /dev/null
+++ b/nixos/tests/ovn/common.nix
@@ -0,0 +1,66 @@
+{ lib, pkgs }:
+
+let
+  certificateDirectory = "/etc/ovn-test-certificates";
+in
+{
+  mkCertificates =
+    domains:
+    pkgs.runCommand "ovn-test-certificates"
+      {
+        nativeBuildInputs = [ pkgs.openssl ];
+      }
+      (
+        lib.concatStringsSep "\n" (
+          lib.mapAttrsToList (domain: names: ''
+            mkdir -p "$out/${domain}"
+            cd "$out/${domain}"
+
+            openssl req -new -newkey rsa:2048 -nodes -x509 \
+              -days 36500 -subj /CN=ovn-test-${domain}-ca \
+              -keyout ca.key -out ca.crt
+
+            for name in ${lib.escapeShellArgs names}; do
+              openssl req -new -newkey rsa:2048 -nodes \
+                -subj "/CN=$name" \
+                -keyout "$name.key" -out "$name.csr"
+              openssl x509 -req -days 36500 \
+                -in "$name.csr" \
+                -CA ca.crt -CAkey ca.key -CAcreateserial \
+                -out "$name.crt"
+            done
+          '') domains
+        )
+      );
+
+  tlsFor = domain: name: {
+    privateKey = "${certificateDirectory}/${domain}/${name}.key";
+    certificate = "${certificateDirectory}/${domain}/${name}.crt";
+    caCertificate = "${certificateDirectory}/${domain}/ca.crt";
+  };
+
+  tlsFlags =
+    domain: name:
+    lib.concatStringsSep " " [
+      "--private-key=${certificateDirectory}/${domain}/${name}.key"
+      "--certificate=${certificateDirectory}/${domain}/${name}.crt"
+      "--ca-cert=${certificateDirectory}/${domain}/ca.crt"
+    ];
+
+  node = certificates: address: {
+    virtualisation.interfaces.eth1 = {
+      vlan = 1;
+      assignIP = false;
+    };
+
+    environment.etc."ovn-test-certificates".source = certificates;
+
+    networking.interfaces.eth1.ipv4.addresses = [
+      {
+        inherit address;
+        prefixLength = 24;
+      }
+    ];
+
+  };
+}
diff --git a/nixos/tests/ovn/multiple-controllers.nix b/nixos/tests/ovn/multiple-controllers.nix
new file mode 100644
index 000000000000..c7e698f8ce10
--- /dev/null
+++ b/nixos/tests/ovn/multiple-controllers.nix
@@ -0,0 +1,169 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  pkgs = config.node.pkgs;
+  common = import ./common.nix { inherit lib pkgs; };
+  certificates = common.mkCertificates {
+    chassis = [
+      "server"
+      "compute-blue"
+      "compute-red"
+    ];
+  };
+in
+{
+  name = "ovn-multiple-controllers";
+  meta.maintainers = pkgs.ovn.meta.maintainers;
+
+  nodes = {
+    central = {
+      imports = [ (common.node certificates "192.168.1.1") ];
+
+      services.ovn = {
+        northbound.enable = true;
+        southbound = {
+          enable = true;
+          tls = common.tlsFor "chassis" "server";
+          listeners.controllers.openFirewall = true;
+        };
+        northd.enable = true;
+      };
+    };
+
+    compute = {
+      imports = [ (common.node certificates "192.168.1.2") ];
+
+      networking.interfaces.eth1.ipv4.addresses = [
+        {
+          address = "192.168.1.22";
+          prefixLength = 24;
+        }
+      ];
+
+      services.ovn.controller = {
+        enable = true;
+        openFirewall = true;
+        settings."ovn-test-global" = "external-id-value";
+        instances = {
+          blue = {
+            chassisName = "compute-blue";
+            encapsulation = {
+              ips = [ "192.168.1.22" ];
+            };
+            tls = common.tlsFor "chassis" "compute-blue";
+            settings = {
+              "ovn-remote" = "ssl:192.168.1.1:6642";
+              "ovn-bridge" = "br-int-blue";
+              "ct-zone-range" = "1-30000";
+            };
+          };
+          red = {
+            chassisName = "compute-red";
+            encapsulation = {
+              ips = [ "192.168.1.2" ];
+            };
+            tls = common.tlsFor "chassis" "compute-red";
+            settings = {
+              "ovn-remote" = "ssl:192.168.1.1:6642";
+              "ovn-bridge" = "br-int-red";
+              "ct-zone-range" = "30001-60000";
+            };
+          };
+        };
+      };
+
+      virtualisation.vswitch.externalIds."test-non-ovn" = "merged-value";
+    };
+  };
+
+  testScript = # python
+    ''
+      import datetime
+      import json
+
+
+      def ovs_external_ids(machine):
+          table = json.loads(
+              machine.succeed(
+                  "ovs-vsctl --format=json --columns=external_ids list Open_vSwitch"
+              )
+          )
+          kind, entries = table["data"][0][0]
+          assert kind == "map"
+          return dict(entries)
+
+
+      start_all()
+
+      central.wait_for_unit("ovn-northd.service")
+      compute.wait_for_unit("ovn-controller-blue.service")
+      compute.wait_for_unit("ovn-controller-red.service")
+
+      nb = "ovn-nbctl --db=unix:/run/ovn/ovnnb_db.sock"
+      sb = "ovn-sbctl --db=unix:/run/ovn/ovnsb_db.sock"
+
+      def sb_find(column, table, condition):
+          return central.succeed(
+              f"{sb} --bare --columns={column} find {table} {condition}"
+          ).strip()
+
+
+      def wait_for_port_binding(logical_port, chassis_name):
+          def is_bound(_):
+              chassis = sb_find("_uuid", "Chassis", f"name={chassis_name}")
+              binding = sb_find(
+                  "chassis",
+                  "Port_Binding",
+                  f"logical_port={logical_port}",
+              )
+              return bool(chassis) and binding == chassis
+
+          retry(is_bound, timeout=datetime.timedelta(seconds=60))
+
+
+      central.wait_until_succeeds(f"{sb} get Chassis compute-blue name | grep -qx compute-blue")
+      central.wait_until_succeeds(f"{sb} get Chassis compute-red name | grep -qx compute-red")
+
+      with subtest("per-controller configuration"):
+          external_ids = ovs_external_ids(compute)
+          for name, expected in {
+              "ovn-test-global": "external-id-value",
+              "test-non-ovn": "merged-value",
+              "ovn-bridge-compute-blue": "br-int-blue",
+              "ovn-bridge-compute-red": "br-int-red",
+              "ovn-encap-type-compute-blue": "geneve",
+              "ovn-encap-ip-compute-blue": "192.168.1.22",
+              "ovn-encap-type-compute-red": "geneve",
+              "ovn-encap-ip-compute-red": "192.168.1.2",
+          }.items():
+              actual = external_ids.get(name)
+              assert actual == expected, f"{name}: expected {expected!r}, got {actual!r}"
+
+          compute.succeed(
+              "ovs-vsctl br-exists br-int-blue",
+              "ovs-vsctl br-exists br-int-red",
+          )
+
+      with subtest("logical ports bind to separate chassis"):
+          central.succeed(
+              f"{nb} ls-add blue-switch",
+              f"{nb} lsp-add blue-switch blue-port",
+              f"{nb} lsp-set-addresses blue-port '00:00:00:00:01:01 10.1.0.1'",
+              f"{nb} ls-add red-switch",
+              f"{nb} lsp-add red-switch red-port",
+              f"{nb} lsp-set-addresses red-port '00:00:00:00:02:01 10.2.0.1'",
+          )
+          compute.succeed(
+              "ovs-vsctl --may-exist add-port br-int-blue blue-vif -- "
+              "set Interface blue-vif type=internal external_ids:iface-id=blue-port",
+              "ovs-vsctl --may-exist add-port br-int-red red-vif -- "
+              "set Interface red-vif type=internal external_ids:iface-id=red-port",
+          )
+          wait_for_port_binding("blue-port", "compute-blue")
+          wait_for_port_binding("red-port", "compute-red")
+    '';
+}
diff --git a/nixos/tests/ovn/raft.nix b/nixos/tests/ovn/raft.nix
new file mode 100644
index 000000000000..8d89b1fe4379
--- /dev/null
+++ b/nixos/tests/ovn/raft.nix
@@ -0,0 +1,240 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+let
+  pkgs = config.node.pkgs;
+  common = import ./common.nix { inherit lib pkgs; };
+  certificates = common.mkCertificates {
+    control-plane = [ "server" ];
+    chassis = [
+      "relay"
+      "node1"
+      "node2"
+      "node3"
+    ];
+  };
+  serverTls = common.tlsFor "control-plane" "server";
+  northboundRemotes = lib.concatStringsSep "," [
+    "ssl:192.168.1.1:6641"
+    "ssl:192.168.1.2:6641"
+    "ssl:192.168.1.3:6641"
+  ];
+  databaseRemotes = lib.concatStringsSep "," [
+    "ssl:192.168.1.1:6642"
+    "ssl:192.168.1.2:6642"
+    "ssl:192.168.1.3:6642"
+  ];
+  northdSouthboundRemotes = lib.concatStringsSep "," [
+    "ssl:192.168.1.1:16642"
+    "ssl:192.168.1.2:16642"
+    "ssl:192.168.1.3:16642"
+  ];
+
+  raftDatabase = address: bootstrap: {
+    enable = true;
+    mode = "raft";
+    listeners.client.openFirewall = true;
+    tls = serverTls;
+    raft = {
+      openFirewall = true;
+      localAddress = address;
+      bootstrap = bootstrap;
+    };
+  };
+
+  node =
+    {
+      address,
+      chassisName,
+      bootstrap,
+    }:
+    {
+      imports = [ (common.node certificates address) ];
+
+      services.ovn = {
+        northbound = raftDatabase address bootstrap;
+        southbound = (raftDatabase address bootstrap) // {
+          listeners = {
+            administration = {
+              openFirewall = true;
+              port = 16642;
+              role = null;
+            };
+          };
+        };
+        relay = {
+          enable = true;
+          tls = common.tlsFor "chassis" "relay";
+          listeners.controllers.openFirewall = true;
+        };
+        northd = {
+          enable = true;
+          northbound = northboundRemotes;
+          southbound = northdSouthboundRemotes;
+          tls = serverTls;
+        };
+
+        controller = {
+          enable = true;
+          openFirewall = true;
+          instances.default = {
+            inherit chassisName;
+            encapsulation = {
+              ips = [ address ];
+            };
+            tls = common.tlsFor "chassis" chassisName;
+            settings."ovn-remote" = databaseRemotes;
+          };
+        };
+      };
+    };
+in
+{
+  name = "ovn-raft";
+  meta.maintainers = pkgs.ovn.meta.maintainers;
+
+  nodes = {
+    node1 = node {
+      address = "192.168.1.1";
+      chassisName = "node1";
+      bootstrap.mode = "create";
+    };
+    node2 = node {
+      address = "192.168.1.2";
+      chassisName = "node2";
+      bootstrap = {
+        mode = "join";
+        address = "192.168.1.1";
+      };
+    };
+    node3 = node {
+      address = "192.168.1.3";
+      chassisName = "node3";
+      bootstrap = {
+        mode = "join";
+        address = "192.168.1.1";
+      };
+    };
+  };
+
+  testScript = # python
+    ''
+      import time
+
+      start_all()
+
+      machines = [node1, node2, node3]
+      for machine in machines:
+          machine.wait_for_unit("ovn-northbound.service", timeout=120)
+          machine.wait_for_unit("ovn-southbound.service", timeout=120)
+          machine.wait_for_unit("ovn-relay.service", timeout=120)
+          machine.wait_for_unit("ovn-northd.service", timeout=120)
+          machine.wait_for_unit("ovn-controller-default.service", timeout=120)
+
+      nb = (
+          "ovn-nbctl --timeout=30 "
+          "${common.tlsFlags "control-plane" "server"} "
+          "--db=${northboundRemotes}"
+      )
+      sb_tls = (
+          "ovn-sbctl --timeout=30 "
+          "${common.tlsFlags "chassis" "node1"} "
+          "--no-leader-only "
+          "--db=ssl:192.168.1.1:6642,ssl:192.168.1.2:6642,ssl:192.168.1.3:6642"
+      )
+
+      def cluster_status(machine, database):
+          socket = "ovnnb_db.ctl" if database == "OVN_Northbound" else "ovnsb_db.ctl"
+          return machine.execute(
+              f"ovn-appctl -t /run/ovn/{socket} cluster/status {database}"
+          )
+
+      def wait_for_leader(database, excluded=None):
+          for _ in range(60):
+              for machine in machines:
+                  if machine is excluded:
+                      continue
+                  status, output = cluster_status(machine, database)
+                  if status == 0 and "Role: leader" in output:
+                      return machine
+              time.sleep(1)
+          raise Exception(f"no leader elected for {database}")
+
+      with subtest("chassis credentials cannot authenticate to the database"):
+          for address in ["192.168.1.1", "192.168.1.2", "192.168.1.3"]:
+              endpoint = f"--db=ssl:{address}:16642 list Chassis"
+              node1.succeed(
+                  "ovn-sbctl --timeout=5 --no-leader-only "
+                  "${common.tlsFlags "control-plane" "server"} "
+                  f"{endpoint}"
+              )
+              node1.fail(
+                  "ovn-sbctl --timeout=5 --no-leader-only "
+                  "${common.tlsFlags "chassis" "node1"} "
+                  "--ca-cert=${serverTls.caCertificate} "
+                  f"{endpoint}"
+              )
+
+      with subtest("overlay connectivity"):
+          node1.succeed(
+              f"{nb} ls-add overlay",
+              f"{nb} lsp-add overlay port1",
+              f"{nb} lsp-set-addresses port1 '00:00:00:00:00:01 10.0.0.1'",
+              f"{nb} lsp-add overlay port2",
+              f"{nb} lsp-set-addresses port2 '00:00:00:00:00:02 10.0.0.2'",
+          )
+          node1.succeed(
+              "ovs-vsctl --may-exist add-port br-int vif1 -- "
+              "set Interface vif1 type=internal external_ids:iface-id=port1",
+              "${pkgs.iproute2}/bin/ip link set vif1 address 00:00:00:00:00:01",
+              "${pkgs.iproute2}/bin/ip addr add 10.0.0.1/24 dev vif1",
+              "${pkgs.iproute2}/bin/ip link set vif1 up",
+          )
+          node2.succeed(
+              "ovs-vsctl --may-exist add-port br-int vif2 -- "
+              "set Interface vif2 type=internal external_ids:iface-id=port2",
+              "${pkgs.iproute2}/bin/ip link set vif2 address 00:00:00:00:00:02",
+              "${pkgs.iproute2}/bin/ip addr add 10.0.0.2/24 dev vif2",
+              "${pkgs.iproute2}/bin/ip link set vif2 up",
+          )
+          node1.wait_until_succeeds("${pkgs.iputils}/bin/ping -I vif1 -c 1 10.0.0.2", timeout=60)
+
+      with subtest("northbound leader failover"):
+          leader = wait_for_leader("OVN_Northbound")
+          leader.succeed("systemctl stop ovn-northbound.service")
+          leader.succeed("systemctl is-active ovn-northd.service")
+          wait_for_leader("OVN_Northbound", excluded=leader)
+          leader.wait_until_succeeds(
+              "ovn-appctl -t /run/ovn/ovn-northd.ctl "
+              "nb-connection-status | grep -qx connected",
+              timeout=60,
+          )
+          node2.succeed(f"{nb} ls-add after-nb-failover")
+          leader.succeed("systemctl start ovn-northbound.service")
+          leader.wait_for_unit("ovn-northbound.service", timeout=60)
+          node1.wait_until_succeeds(f"{nb} ls-list | grep -q after-nb-failover")
+
+      with subtest("southbound leader failover"):
+          leader = wait_for_leader("OVN_Southbound")
+          leader.succeed("systemctl stop ovn-southbound.service")
+          leader.succeed("systemctl is-active ovn-northd.service")
+          wait_for_leader("OVN_Southbound", excluded=leader)
+          leader.wait_until_succeeds(
+              "ovn-appctl -t /run/ovn/ovn-northd.ctl "
+              "sb-connection-status | grep -qx connected",
+              timeout=60,
+          )
+          node3.succeed(f"{nb} ls-add after-sb-failover")
+          node1.wait_until_succeeds(
+              f"{sb_tls} --bare --columns=_uuid "
+              "find Datapath_Binding external_ids:name=after-sb-failover | grep -q .",
+              timeout=60,
+          )
+          node1.wait_until_succeeds("${pkgs.iputils}/bin/ping -I vif1 -c 1 10.0.0.2", timeout=30)
+          leader.succeed("systemctl start ovn-southbound.service")
+          leader.wait_for_unit("ovn-southbound.service", timeout=60)
+    '';
+}
diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 874f7cc1949d..88010c96629a 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -8,6 +8,7 @@
   libbpf,
   libcap_ng,
   nix-update-script,
+  nixosTests,
   numactl,
   openssl,
   pkg-config,
@@ -209,9 +210,14 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests = callPackage ./tests.nix { ovn = finalAttrs.finalPackage; };
-
     updateScript = nix-update-script { };
+    tests = callPackage ./tests.nix { ovn = finalAttrs.finalPackage; } // {
+      inherit (nixosTests.ovn)
+        basic
+        multiple-controllers
+        raft
+        ;
+    };
   };
 
   meta = {
