From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kafka: migrate to runTest
Date: Sun, 23 Aug 2026 05:11:06 +0000
Message-ID: <555620.patch.2bc9aa576404@nixpkgs.nixlore.dev>
In-Reply-To: <555620@nixpkgs.nixlore.dev>
References: <555620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555620/commits/2bc9aa576404d0aa472dc8630a8be387414462d4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0 rebuilds!

Part of https://github.com/NixOS/nixpkgs/issues/386873

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix         |   4 +-
 nixos/tests/kafka/base.nix        |  11 +-
 nixos/tests/kafka/cluster.nix     | 346 +++++++++++++-------------
 nixos/tests/kafka/default.nix     |  14 +-
 nixos/tests/kafka/mirrormaker.nix | 392 +++++++++++++++---------------
 5 files changed, 386 insertions(+), 381 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 077989af66f8..140e6a57f244 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -886,7 +886,9 @@ in
     ];
     rancherDistro = "k3s";
   };
-  kafka = handleTest ./kafka { };
+  kafka = import ./kafka {
+    inherit runTest pkgs;
+  };
   kaidan = runTest ./kaidan;
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index 3a37048ca362..f7bce7f79cf7 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -1,12 +1,17 @@
-{ pkgs, ... }:
+{
+  pkgs,
+  runTest,
+  lib,
+  ...
+}:
 
-with pkgs.lib;
+with lib;
 
 let
   makeKafkaTest =
     name:
     { kafkaPackage }:
-    (import ../make-test-python.nix {
+    (runTest {
       inherit name;
 
       nodes = {
diff --git a/nixos/tests/kafka/cluster.nix b/nixos/tests/kafka/cluster.nix
index ace64a3d3da2..5c5b87add3be 100644
--- a/nixos/tests/kafka/cluster.nix
+++ b/nixos/tests/kafka/cluster.nix
@@ -1,199 +1,197 @@
-import ../make-test-python.nix (
-  { lib, pkgs, ... }:
-
-  let
-    inherit (lib) mkMerge;
-
-    # Generate with `kafka-storage.sh random-uuid`
-    clusterId = "ii5pZE5LRkSeWrnyBhMOYQ";
-
-    kafkaConfig = {
-      networking.firewall.allowedTCPPorts = [
-        9092
-        9093
-      ];
-
-      virtualisation.diskSize = 1024;
-      virtualisation.memorySize = 1024 * 2;
-
-      environment.systemPackages = [ pkgs.apacheKafka ];
-
-      services.apache-kafka = {
-        enable = true;
-
-        clusterId = "${clusterId}";
-
-        formatLogDirs = true;
-
-        settings = {
-          listeners = [
-            "PLAINTEXT://:9092"
-            "CONTROLLER://:9093"
-          ];
-          "listener.security.protocol.map" = [
-            "PLAINTEXT:PLAINTEXT"
-            "CONTROLLER:PLAINTEXT"
-          ];
-          "controller.quorum.voters" = lib.imap1 (i: name: "${toString i}@${name}:9093") (
-            builtins.attrNames kafkaNodes
-          );
-          "controller.listener.names" = [ "CONTROLLER" ];
-
-          "process.roles" = [
-            "broker"
-            "controller"
-          ];
-
-          "log.dirs" = [ "/var/lib/apache-kafka" ];
-          "num.partitions" = 6;
-          "offsets.topic.replication.factor" = 2;
-          "transaction.state.log.replication.factor" = 2;
-          "transaction.state.log.min.isr" = 2;
-        };
-      };
-
-      systemd.services.apache-kafka = {
-        after = [ "network-online.target" ];
-        requires = [ "network-online.target" ];
-        serviceConfig.StateDirectory = "apache-kafka";
+{ lib, pkgs, ... }:
+
+let
+  inherit (lib) mkMerge;
+
+  # Generate with `kafka-storage.sh random-uuid`
+  clusterId = "ii5pZE5LRkSeWrnyBhMOYQ";
+
+  kafkaConfig = {
+    networking.firewall.allowedTCPPorts = [
+      9092
+      9093
+    ];
+
+    virtualisation.diskSize = 1024;
+    virtualisation.memorySize = 1024 * 2;
+
+    environment.systemPackages = [ pkgs.apacheKafka ];
+
+    services.apache-kafka = {
+      enable = true;
+
+      clusterId = "${clusterId}";
+
+      formatLogDirs = true;
+
+      settings = {
+        listeners = [
+          "PLAINTEXT://:9092"
+          "CONTROLLER://:9093"
+        ];
+        "listener.security.protocol.map" = [
+          "PLAINTEXT:PLAINTEXT"
+          "CONTROLLER:PLAINTEXT"
+        ];
+        "controller.quorum.voters" = lib.imap1 (i: name: "${toString i}@${name}:9093") (
+          builtins.attrNames kafkaNodes
+        );
+        "controller.listener.names" = [ "CONTROLLER" ];
+
+        "process.roles" = [
+          "broker"
+          "controller"
+        ];
+
+        "log.dirs" = [ "/var/lib/apache-kafka" ];
+        "num.partitions" = 6;
+        "offsets.topic.replication.factor" = 2;
+        "transaction.state.log.replication.factor" = 2;
+        "transaction.state.log.min.isr" = 2;
       };
     };
 
-    extraKafkaConfig = {
-      kafka1 = {
-        services.apache-kafka.settings = {
-          "node.id" = 1;
-          "broker.rack" = 1;
-        };
-      };
-
-      kafka2 = {
-        services.apache-kafka.settings = {
-          "node.id" = 2;
-          "broker.rack" = 2;
-        };
-      };
+    systemd.services.apache-kafka = {
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
+      serviceConfig.StateDirectory = "apache-kafka";
+    };
+  };
 
-      kafka3 = {
-        services.apache-kafka.settings = {
-          "node.id" = 3;
-          "broker.rack" = 3;
-        };
+  extraKafkaConfig = {
+    kafka1 = {
+      services.apache-kafka.settings = {
+        "node.id" = 1;
+        "broker.rack" = 1;
       };
+    };
 
-      kafka4 = {
-        services.apache-kafka.settings = {
-          "node.id" = 4;
-          "broker.rack" = 3;
-        };
+    kafka2 = {
+      services.apache-kafka.settings = {
+        "node.id" = 2;
+        "broker.rack" = 2;
       };
     };
 
-    kafkaNodes = builtins.mapAttrs (
-      _: val:
-      mkMerge [
-        val
-        kafkaConfig
-      ]
-    ) extraKafkaConfig;
-  in
-  {
-    name = "kafka-cluster";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ jpds ];
+    kafka3 = {
+      services.apache-kafka.settings = {
+        "node.id" = 3;
+        "broker.rack" = 3;
+      };
     };
 
-    nodes = {
-      inherit (kafkaNodes)
-        kafka1
-        kafka2
-        kafka3
-        kafka4
-        ;
-
-      client =
-        { config, ... }:
-        {
-          environment.systemPackages = [ pkgs.apacheKafka ];
-          virtualisation.diskSize = 1024;
-        };
+    kafka4 = {
+      services.apache-kafka.settings = {
+        "node.id" = 4;
+        "broker.rack" = 3;
+      };
     };
+  };
+
+  kafkaNodes = builtins.mapAttrs (
+    _: val:
+    mkMerge [
+      val
+      kafkaConfig
+    ]
+  ) extraKafkaConfig;
+in
+{
+  name = "kafka-cluster";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ jpds ];
+  };
+
+  nodes = {
+    inherit (kafkaNodes)
+      kafka1
+      kafka2
+      kafka3
+      kafka4
+      ;
+
+    client =
+      { config, ... }:
+      {
+        environment.systemPackages = [ pkgs.apacheKafka ];
+        virtualisation.diskSize = 1024;
+      };
+  };
 
-    testScript = ''
-      import json
-
-      for machine in kafka1, kafka2, kafka3, kafka4:
-        machine.wait_for_unit("apache-kafka")
-
-      for machine in kafka1, kafka2, kafka3, kafka4:
-        machine.wait_for_open_port(9092)
-        machine.wait_for_open_port(9093)
-
-        machine.wait_until_succeeds(
-          "journalctl -o cat -u apache-kafka.service | grep 'Transition from STARTING to STARTED'"
-        )
-
-        machine.wait_until_succeeds(
-          "journalctl -o cat -u apache-kafka.service | grep 'Kafka Server started'"
-        )
+  testScript = ''
+    import json
 
-        machine.wait_until_succeeds(
-          "journalctl -o cat -u apache-kafka.service | grep 'BrokerLifecycleManager' | grep 'Incarnation [[:graph:]]\+ of broker [[:digit:]] in cluster ${clusterId}'"
-        )
+    for machine in kafka1, kafka2, kafka3, kafka4:
+      machine.wait_for_unit("apache-kafka")
 
-      current_voters_json = kafka1.wait_until_succeeds(
-        "kafka-metadata-quorum.sh --bootstrap-server kafka1:9092,kafka2:9092,kafka3:9092 describe --status | grep CurrentVoters"
-      ).replace("CurrentVoters:", "")
+    for machine in kafka1, kafka2, kafka3, kafka4:
+      machine.wait_for_open_port(9092)
+      machine.wait_for_open_port(9093)
 
-      voters = json.loads(current_voters_json)
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u apache-kafka.service | grep 'Transition from STARTING to STARTED'"
+      )
 
-      assert len(voters) == 4
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u apache-kafka.service | grep 'Kafka Server started'"
+      )
 
-      kafka1.wait_until_succeeds(
-        "kafka-topics.sh --bootstrap-server kafka1:9092 --create --topic test-123 --replication-factor 2"
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u apache-kafka.service | grep 'BrokerLifecycleManager' | grep 'Incarnation [[:graph:]]\+ of broker [[:digit:]] in cluster ${clusterId}'"
       )
 
-      for machine in kafka1, kafka2, kafka3, kafka4:
-        machine.wait_until_succeeds(
-          "journalctl -o cat -u apache-kafka.service | grep -E 'Created log for partition test-123-[[:digit:]] in /var/lib/apache-kafka/test-123-[[:digit:]] with properties'"
-        )
+    current_voters_json = kafka1.wait_until_succeeds(
+      "kafka-metadata-quorum.sh --bootstrap-server kafka1:9092,kafka2:9092,kafka3:9092 describe --status | grep CurrentVoters"
+    ).replace("CurrentVoters:", "")
 
-      kafka1.wait_until_succeeds(
-        "kafka-topics.sh --bootstrap-server=kafka1:9092 --describe --topic test-123 | "
-        + "grep 'PartitionCount: 6'"
-      )
+    voters = json.loads(current_voters_json)
 
-      # Should never see a replica on both 3 and 4 as they're in the same rack
-      kafka1.fail(
-        "kafka-topics.sh --bootstrap-server=kafka1:9092 --describe --topic test-123 | "
-        + "grep -E 'Replicas: (3,4|4,3)'"
-      )
+    assert len(voters) == 4
 
-      client.succeed(
-          "echo 'test 2' | "
-          + "kafka-console-producer.sh "
-          + "--bootstrap-server kafka1:9092 "
-          + "--topic test-123"
-      )
-      assert "test 2" in client.succeed(
-          "kafka-console-consumer.sh "
-          + "--bootstrap-server kafka2:9092 --topic test-123 "
-          + "--group readtest "
-          + "--from-beginning --max-messages 1"
-      )
+    kafka1.wait_until_succeeds(
+      "kafka-topics.sh --bootstrap-server kafka1:9092 --create --topic test-123 --replication-factor 2"
+    )
 
-      client.succeed(
-          "echo 'test 3' | "
-          + "kafka-console-producer.sh "
-          + "--bootstrap-server kafka2:9092 "
-          + "--topic test-123"
+    for machine in kafka1, kafka2, kafka3, kafka4:
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u apache-kafka.service | grep -E 'Created log for partition test-123-[[:digit:]] in /var/lib/apache-kafka/test-123-[[:digit:]] with properties'"
       )
-      assert "test 3" in client.succeed(
-          "kafka-console-consumer.sh "
-          + "--bootstrap-server kafka3:9092 --topic test-123 "
-          + "--group readtest "
-          + "--max-messages 1"
-      )
-    '';
-  }
-)
+
+    kafka1.wait_until_succeeds(
+      "kafka-topics.sh --bootstrap-server=kafka1:9092 --describe --topic test-123 | "
+      + "grep 'PartitionCount: 6'"
+    )
+
+    # Should never see a replica on both 3 and 4 as they're in the same rack
+    kafka1.fail(
+      "kafka-topics.sh --bootstrap-server=kafka1:9092 --describe --topic test-123 | "
+      + "grep -E 'Replicas: (3,4|4,3)'"
+    )
+
+    client.succeed(
+        "echo 'test 2' | "
+        + "kafka-console-producer.sh "
+        + "--bootstrap-server kafka1:9092 "
+        + "--topic test-123"
+    )
+    assert "test 2" in client.succeed(
+        "kafka-console-consumer.sh "
+        + "--bootstrap-server kafka2:9092 --topic test-123 "
+        + "--group readtest "
+        + "--from-beginning --max-messages 1"
+    )
+
+    client.succeed(
+        "echo 'test 3' | "
+        + "kafka-console-producer.sh "
+        + "--bootstrap-server kafka2:9092 "
+        + "--topic test-123"
+    )
+    assert "test 3" in client.succeed(
+        "kafka-console-consumer.sh "
+        + "--bootstrap-server kafka3:9092 --topic test-123 "
+        + "--group readtest "
+        + "--max-messages 1"
+    )
+  '';
+}
diff --git a/nixos/tests/kafka/default.nix b/nixos/tests/kafka/default.nix
index 1056117a9a10..26e66da519a8 100644
--- a/nixos/tests/kafka/default.nix
+++ b/nixos/tests/kafka/default.nix
@@ -1,11 +1,13 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../../.. { inherit system config; },
+  runTest,
+  pkgs,
 }:
 
 {
-  base = import ./base.nix { inherit system pkgs; };
-  cluster = import ./cluster.nix { inherit system pkgs; };
-  mirrormaker = import ./mirrormaker.nix { inherit system pkgs; };
+  base = import ./base.nix {
+    inherit pkgs runTest;
+    inherit (pkgs) lib;
+  };
+  cluster = runTest ./cluster.nix;
+  mirrormaker = runTest ./mirrormaker.nix;
 }
diff --git a/nixos/tests/kafka/mirrormaker.nix b/nixos/tests/kafka/mirrormaker.nix
index 623f729d9fab..e50ab37943b5 100644
--- a/nixos/tests/kafka/mirrormaker.nix
+++ b/nixos/tests/kafka/mirrormaker.nix
@@ -1,240 +1,238 @@
-import ../make-test-python.nix (
-  { lib, pkgs, ... }:
+{ lib, pkgs, ... }:
 
-  let
-    inherit (lib) mkMerge;
+let
+  inherit (lib) mkMerge;
 
-    # Generate with `kafka-storage.sh random-uuid`
-    clusterAId = "ihzlrasUQ9O3Yy0ZWYkd6w";
+  # Generate with `kafka-storage.sh random-uuid`
+  clusterAId = "ihzlrasUQ9O3Yy0ZWYkd6w";
 
-    clusterBId = "Bnu_zrzKRH6-7KcK7t3I5Q";
+  clusterBId = "Bnu_zrzKRH6-7KcK7t3I5Q";
 
-    kafkaConfig = {
-      networking.firewall.allowedTCPPorts = [
-        9092
-        9093
-      ];
+  kafkaConfig = {
+    networking.firewall.allowedTCPPorts = [
+      9092
+      9093
+    ];
 
-      virtualisation.diskSize = 1024;
-      virtualisation.memorySize = 1024 * 2;
+    virtualisation.diskSize = 1024;
+    virtualisation.memorySize = 1024 * 2;
 
-      environment.systemPackages = [ pkgs.apacheKafka ];
+    environment.systemPackages = [ pkgs.apacheKafka ];
 
-      services.apache-kafka = {
-        enable = true;
+    services.apache-kafka = {
+      enable = true;
 
-        formatLogDirs = true;
+      formatLogDirs = true;
 
-        settings = {
-          listeners = [
-            "PLAINTEXT://:9092"
-            "CONTROLLER://:9093"
-          ];
-          "listener.security.protocol.map" = [
-            "PLAINTEXT:PLAINTEXT"
-            "CONTROLLER:PLAINTEXT"
-          ];
-          "controller.listener.names" = [ "CONTROLLER" ];
-
-          "process.roles" = [
-            "broker"
-            "controller"
-          ];
-
-          "log.dirs" = [ "/var/lib/apache-kafka" ];
-          "num.partitions" = 1;
-          "offsets.topic.replication.factor" = 1;
-          "transaction.state.log.replication.factor" = 1;
-          "transaction.state.log.min.isr" = 1;
-        };
-      };
+      settings = {
+        listeners = [
+          "PLAINTEXT://:9092"
+          "CONTROLLER://:9093"
+        ];
+        "listener.security.protocol.map" = [
+          "PLAINTEXT:PLAINTEXT"
+          "CONTROLLER:PLAINTEXT"
+        ];
+        "controller.listener.names" = [ "CONTROLLER" ];
+
+        "process.roles" = [
+          "broker"
+          "controller"
+        ];
 
-      systemd.services.apache-kafka = {
-        after = [ "network-online.target" ];
-        requires = [ "network-online.target" ];
-        serviceConfig.StateDirectory = "apache-kafka";
+        "log.dirs" = [ "/var/lib/apache-kafka" ];
+        "num.partitions" = 1;
+        "offsets.topic.replication.factor" = 1;
+        "transaction.state.log.replication.factor" = 1;
+        "transaction.state.log.min.isr" = 1;
       };
     };
 
-    extraKafkaConfig = {
-      kafkaa1 = {
-        services.apache-kafka = {
-          clusterId = "${clusterAId}";
-
-          settings = {
-            "node.id" = 1;
-            "controller.quorum.voters" = [ "1@kafkaa1:9093" ];
-          };
-        };
-      };
+    systemd.services.apache-kafka = {
+      after = [ "network-online.target" ];
+      requires = [ "network-online.target" ];
+      serviceConfig.StateDirectory = "apache-kafka";
+    };
+  };
 
-      kafkab1 = {
-        services.apache-kafka = {
-          clusterId = "${clusterBId}";
+  extraKafkaConfig = {
+    kafkaa1 = {
+      services.apache-kafka = {
+        clusterId = "${clusterAId}";
 
-          settings = {
-            "node.id" = 1;
-            "controller.quorum.voters" = [ "1@kafkab1:9093" ];
-          };
+        settings = {
+          "node.id" = 1;
+          "controller.quorum.voters" = [ "1@kafkaa1:9093" ];
         };
       };
     };
 
-    kafkaNodes = builtins.mapAttrs (
-      _: val:
-      mkMerge [
-        val
-        kafkaConfig
-      ]
-    ) extraKafkaConfig;
-
-    mirrorMakerProperties = pkgs.writeText "mm2.properties" ''
-      name = A->B
-
-      clusters = A, B
-
-      A.bootstrap.servers = kafkaa1:9092
-      B.bootstrap.servers = kafkab1:9092
-
-      A->B.enabled = true
-      A->B.topics = .*
-
-      B->A.enabled = false
-      B->A.topics = .*
-
-      replication.factor=1
-      replication.policy.class=org.apache.kafka.connect.mirror.IdentityReplicationPolicy
-
-      tasks.max = 2
-      refresh.topics.enabled = true
-      refresh.topics.interval.seconds = 5
-      sync.topic.configs.enabled = true
-
-      checkpoints.topic.replication.factor=1
-      heartbeats.topic.replication.factor=1
-      offset-syncs.topic.replication.factor=1
-
-      offset.storage.replication.factor=1
-      status.storage.replication.factor=1
-      config.storage.replication.factor=1
+    kafkab1 = {
+      services.apache-kafka = {
+        clusterId = "${clusterBId}";
 
-      emit.checkpoints.enabled = true
-      emit.checkpoints.interval.seconds = 5
-    '';
-  in
-  {
-    name = "kafka-mirrormaker";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ jpds ];
+        settings = {
+          "node.id" = 1;
+          "controller.quorum.voters" = [ "1@kafkab1:9093" ];
+        };
+      };
     };
-
-    nodes = {
-      inherit (kafkaNodes) kafkaa1 kafkab1;
-
-      mirrormaker =
-        { config, ... }:
-        {
-          virtualisation.diskSize = 1024;
-          virtualisation.memorySize = 1024 * 2;
-
-          # Define a mirrormaker systemd service
-          systemd.services.kafka-connect-mirror-maker = {
-            after = [ "network-online.target" ];
-            requires = [ "network-online.target" ];
-            wantedBy = [ "multi-user.target" ];
-
-            serviceConfig = {
-              ExecStart = ''
-                ${pkgs.apacheKafka}/bin/connect-mirror-maker.sh ${mirrorMakerProperties}
-              '';
-              Restart = "on-failure";
-              RestartSec = "5s";
-            };
+  };
+
+  kafkaNodes = builtins.mapAttrs (
+    _: val:
+    mkMerge [
+      val
+      kafkaConfig
+    ]
+  ) extraKafkaConfig;
+
+  mirrorMakerProperties = pkgs.writeText "mm2.properties" ''
+    name = A->B
+
+    clusters = A, B
+
+    A.bootstrap.servers = kafkaa1:9092
+    B.bootstrap.servers = kafkab1:9092
+
+    A->B.enabled = true
+    A->B.topics = .*
+
+    B->A.enabled = false
+    B->A.topics = .*
+
+    replication.factor=1
+    replication.policy.class=org.apache.kafka.connect.mirror.IdentityReplicationPolicy
+
+    tasks.max = 2
+    refresh.topics.enabled = true
+    refresh.topics.interval.seconds = 5
+    sync.topic.configs.enabled = true
+
+    checkpoints.topic.replication.factor=1
+    heartbeats.topic.replication.factor=1
+    offset-syncs.topic.replication.factor=1
+
+    offset.storage.replication.factor=1
+    status.storage.replication.factor=1
+    config.storage.replication.factor=1
+
+    emit.checkpoints.enabled = true
+    emit.checkpoints.interval.seconds = 5
+  '';
+in
+{
+  name = "kafka-mirrormaker";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ jpds ];
+  };
+
+  nodes = {
+    inherit (kafkaNodes) kafkaa1 kafkab1;
+
+    mirrormaker =
+      { config, ... }:
+      {
+        virtualisation.diskSize = 1024;
+        virtualisation.memorySize = 1024 * 2;
+
+        # Define a mirrormaker systemd service
+        systemd.services.kafka-connect-mirror-maker = {
+          after = [ "network-online.target" ];
+          requires = [ "network-online.target" ];
+          wantedBy = [ "multi-user.target" ];
+
+          serviceConfig = {
+            ExecStart = ''
+              ${pkgs.apacheKafka}/bin/connect-mirror-maker.sh ${mirrorMakerProperties}
+            '';
+            Restart = "on-failure";
+            RestartSec = "5s";
           };
         };
-    };
-
-    testScript = ''
-      import json
+      };
+  };
 
-      for machine in kafkaa1, kafkab1:
-        machine.wait_for_unit("apache-kafka")
+  testScript = ''
+    import json
 
-      for machine in kafkaa1, kafkab1:
-        machine.wait_for_open_port(9092)
-        machine.wait_for_open_port(9093)
+    for machine in kafkaa1, kafkab1:
+      machine.wait_for_unit("apache-kafka")
 
-        machine.wait_until_succeeds(
-          "journalctl -o cat -u apache-kafka.service | grep 'Transition from STARTING to STARTED'"
-        )
+    for machine in kafkaa1, kafkab1:
+      machine.wait_for_open_port(9092)
+      machine.wait_for_open_port(9093)
 
-        machine.wait_until_succeeds(
-          "journalctl -o cat -u apache-kafka.service | grep 'Kafka Server started'"
-        )
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u apache-kafka.service | grep 'Transition from STARTING to STARTED'"
+      )
 
-      for machine in kafkaa1, kafkab1:
-        current_voters_json = machine.wait_until_succeeds(
-          f"kafka-metadata-quorum.sh --bootstrap-server {machine.name}:9092 describe --status | grep CurrentVoters"
-        ).replace("CurrentVoters:", "")
+      machine.wait_until_succeeds(
+        "journalctl -o cat -u apache-kafka.service | grep 'Kafka Server started'"
+      )
 
-        voters = json.loads(current_voters_json)
+    for machine in kafkaa1, kafkab1:
+      current_voters_json = machine.wait_until_succeeds(
+        f"kafka-metadata-quorum.sh --bootstrap-server {machine.name}:9092 describe --status | grep CurrentVoters"
+      ).replace("CurrentVoters:", "")
 
-        assert len(voters) == 1
+      voters = json.loads(current_voters_json)
 
-      mirrormaker.wait_for_unit("kafka-connect-mirror-maker")
+      assert len(voters) == 1
 
-      mirrormaker.wait_until_succeeds(
-        "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Kafka MirrorMaker initializing'"
-      )
-      mirrormaker.wait_until_succeeds(
-        "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Targeting clusters \[A, B\]'"
-      )
-      mirrormaker.wait_until_succeeds(
-        "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'INFO \[Worker clientId=A->B, groupId=A-mm2\] Finished starting connectors and tasks'"
-      )
+    mirrormaker.wait_for_unit("kafka-connect-mirror-maker")
 
-      mirrormaker.wait_until_succeeds(
-        """
-          journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'INFO \[MirrorSourceConnector\|task-0\] \[Producer clientId=A->B\|A->B-0\|offset-syncs-source-producer\] Cluster ID: ${clusterAId}'
-        """
-      )
+    mirrormaker.wait_until_succeeds(
+      "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Kafka MirrorMaker initializing'"
+    )
+    mirrormaker.wait_until_succeeds(
+      "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Targeting clusters \[A, B\]'"
+    )
+    mirrormaker.wait_until_succeeds(
+      "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'INFO \[Worker clientId=A->B, groupId=A-mm2\] Finished starting connectors and tasks'"
+    )
 
-      kafkaa1.wait_until_succeeds(
-        "journalctl -o cat -u apache-kafka.service | grep 'Stabilized group B-mm2'"
-      )
+    mirrormaker.wait_until_succeeds(
+      """
+        journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'INFO \[MirrorSourceConnector\|task-0\] \[Producer clientId=A->B\|A->B-0\|offset-syncs-source-producer\] Cluster ID: ${clusterAId}'
+      """
+    )
 
-      kafkab1.wait_until_succeeds(
-        "journalctl -o cat -u apache-kafka.service | grep 'Stabilized group A-mm2'"
-      )
+    kafkaa1.wait_until_succeeds(
+      "journalctl -o cat -u apache-kafka.service | grep 'Stabilized group B-mm2'"
+    )
 
-      kafkaa1.wait_until_succeeds(
-        "kafka-topics.sh --bootstrap-server localhost:9092 --create --topic test-mm-1 --partitions 1 --replication-factor 1"
-      )
+    kafkab1.wait_until_succeeds(
+      "journalctl -o cat -u apache-kafka.service | grep 'Stabilized group A-mm2'"
+    )
 
-      for machine in kafkaa1, kafkab1:
-        machine.succeed(
-          "kafka-topics.sh --bootstrap-server localhost:9092 --list | grep 'test-mm-1'"
-        )
+    kafkaa1.wait_until_succeeds(
+      "kafka-topics.sh --bootstrap-server localhost:9092 --create --topic test-mm-1 --partitions 1 --replication-factor 1"
+    )
 
-      mirrormaker.wait_until_succeeds(
-        "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'replicating [[:digit:]]\+ topic-partitions A->B: \[test-mm-1-0\]'"
+    for machine in kafkaa1, kafkab1:
+      machine.succeed(
+        "kafka-topics.sh --bootstrap-server localhost:9092 --list | grep 'test-mm-1'"
       )
 
-      mirrormaker.wait_until_succeeds(
-        "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Found [[:digit:]]\+ new topic-partitions on A'"
-      )
+    mirrormaker.wait_until_succeeds(
+      "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'replicating [[:digit:]]\+ topic-partitions A->B: \[test-mm-1-0\]'"
+    )
 
-      kafkaa1.wait_until_succeeds(
-        "kafka-verifiable-producer.sh --bootstrap-server kafkaa1:9092 --throughput 10 --max-messages 100 --topic test-mm-1"
-      )
+    mirrormaker.wait_until_succeeds(
+      "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Found [[:digit:]]\+ new topic-partitions on A'"
+    )
 
-      mirrormaker.wait_until_succeeds(
-        "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Committing offsets for [[:digit:]]\+ acknowledged messages'"
-      )
+    kafkaa1.wait_until_succeeds(
+      "kafka-verifiable-producer.sh --bootstrap-server kafkaa1:9092 --throughput 10 --max-messages 100 --topic test-mm-1"
+    )
 
-      kafkab1.wait_until_succeeds(
-        "kafka-verifiable-consumer.sh --bootstrap-server kafkab1:9092 --topic test-mm-1 --group-id testreplication --max-messages 100"
-      )
-    '';
-  }
-)
+    mirrormaker.wait_until_succeeds(
+      "journalctl -o cat -u kafka-connect-mirror-maker.service | grep 'Committing offsets for [[:digit:]]\+ acknowledged messages'"
+    )
+
+    kafkab1.wait_until_succeeds(
+      "kafka-verifiable-consumer.sh --bootstrap-server kafkab1:9092 --topic test-mm-1 --group-id testreplication --max-messages 100"
+    )
+  '';
+}
