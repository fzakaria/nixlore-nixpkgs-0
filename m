From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/55] Revert "apacheKafka: drop 3.6"
Date: Tue, 22 Jul 2025 00:27:01 +0000
Message-ID: <427277.patch.ee295804d75a@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/ee295804d75aa28e3cf9237a77eac45bf1177011
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e28cde906f79288f7fc4558e91fb3c79f9bde2d2.
---
 nixos/tests/kafka/base.nix            | 4 ++++
 pkgs/servers/apache-kafka/default.nix | 7 +++++++
 pkgs/top-level/aliases.nix            | 3 +--
 pkgs/top-level/all-packages.nix       | 1 +
 4 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index 80121a722465..7166b8e174b1 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -119,6 +119,10 @@ let
 in
 with pkgs;
 {
+  kafka_3_6 = makeKafkaTest "kafka_3_6" {
+    kafkaPackage = apacheKafka_3_6;
+    mode = "zookeeper";
+  };
   kafka_3_7 = makeKafkaTest "kafka_3_7" {
     kafkaPackage = apacheKafka_3_7;
     mode = "zookeeper";
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 71e3e6c97e1e..c326003d9c1b 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -42,6 +42,13 @@ let
       jre = jdk17_headless;
       nixosTest = nixosTests.kafka.base.kafka_3_7;
     };
+    "3_6" = {
+      kafkaVersion = "3.6.2";
+      scalaVersion = "2.13";
+      sha256 = "sha256-wxfkf3cUHTFG6VY9nLodZIbIHmcLIR7OasRqn3Lkqqw=";
+      jre = jdk17_headless;
+      nixosTest = nixosTests.kafka.base.kafka_3_6;
+    };
   };
 
   build =
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a9a43e5d8bb9..9ce796d95a6f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -286,8 +286,7 @@ mapAliases {
   anbox = throw "'anbox' has been removed as the upstream project is unmaintained, see https://github.com/anbox/.github/blob/main/profile/README.md"; # Added 2025-01-04
   antic = throw "'antic' has been removed as it has been merged into 'flint3'"; # Added 2025-03-28
   anevicon = throw "'anevicon' has been removed because the upstream repository no longer exists"; # Added 2025-01-26
-  apacheKafka_3_5 = throw "apacheKafka_2_8 through _3_6 have been removed from nixpkgs as outdated"; # Added 2024-06-13
-  apacheKafka_3_6 = throw "apacheKafka_2_8 through _3_6 have been removed from nixpkgs as outdated"; # Added 2024-11-27
+  apacheKafka_3_5 = throw "apacheKafka_2_8 through _3_5 have been removed from nixpkgs as outdated"; # Added 2024-06-13
   antimicroX = throw "'antimicroX' has been renamed to/replaced by 'antimicrox'"; # Converted to throw 2024-10-17
   apacheAnt = ant; # Added 2024-11-28
   apple-sdk_10_12 = throw "apple-sdk_10_12 was removed as Nixpkgs no longer supports macOS 10.12; see the 25.05 release notes"; # Added 2024-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f3a8d216a38..738471c234fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7922,6 +7922,7 @@ with pkgs;
   antlr = antlr4;
 
   inherit (callPackages ../servers/apache-kafka { })
+    apacheKafka_3_6
     apacheKafka_3_7
     apacheKafka_3_8
     apacheKafka_3_9
