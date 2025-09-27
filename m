From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheKafka: Deprecate 3.7 and 3.8 series
Date: Sat, 27 Sep 2025 10:33:30 +0000
Message-ID: <446610.patch.65715b99bb08@nixpkgs.nixlore.dev>
In-Reply-To: <446610@nixpkgs.nixlore.dev>
References: <446610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446610/commits/65715b99bb0834be682d30e52cca743a6c270446
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka/base.nix            |  8 --------
 pkgs/servers/apache-kafka/default.nix | 14 --------------
 pkgs/top-level/aliases.nix            |  6 ++++--
 pkgs/top-level/all-packages.nix       |  2 --
 4 files changed, 4 insertions(+), 26 deletions(-)

diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index e2d9c9edfa8a..e1d5d058f797 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -118,14 +118,6 @@ let
 in
 with pkgs;
 {
-  kafka_3_7 = makeKafkaTest "kafka_3_7" {
-    kafkaPackage = apacheKafka_3_7;
-    mode = "zookeeper";
-  };
-  kafka_3_8 = makeKafkaTest "kafka_3_8" {
-    kafkaPackage = apacheKafka_3_8;
-    mode = "zookeeper";
-  };
   kafka_3_9 = makeKafkaTest "kafka_3_9" {
     kafkaPackage = apacheKafka_3_9;
     mode = "zookeeper";
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index a9e54e7a8f4f..024646625193 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -35,20 +35,6 @@ let
       jre = jdk17_headless;
       nixosTest = nixosTests.kafka.base.kafka_3_9;
     };
-    "3_8" = {
-      kafkaVersion = "3.8.1";
-      scalaVersion = "2.13";
-      sha256 = "sha256-IhdChtYMqmKyVQbEhpRLxuBNjLLS8VCD0v60gjl3i2I=";
-      jre = jdk17_headless;
-      nixosTest = nixosTests.kafka.base.kafka_3_8;
-    };
-    "3_7" = {
-      kafkaVersion = "3.7.2";
-      scalaVersion = "2.13";
-      sha256 = "sha256-eZgLcO2D8R4so3qU1k6+QS1ImeI+YKAsJdQILzooLW8=";
-      jre = jdk17_headless;
-      nixosTest = nixosTests.kafka.base.kafka_3_7;
-    };
   };
 
   build =
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 236070d1d0e0..1cb71b8af716 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -449,8 +449,10 @@ mapAliases {
   anbox = throw "'anbox' has been removed as the upstream project is unmaintained, see https://github.com/anbox/.github/blob/main/profile/README.md"; # Added 2025-01-04
   antic = throw "'antic' has been removed as it has been merged into 'flint3'"; # Added 2025-03-28
   anevicon = throw "'anevicon' has been removed because the upstream repository no longer exists"; # Added 2025-01-26
-  apacheKafka_3_5 = throw "apacheKafka_2_8 through _3_6 have been removed from nixpkgs as outdated"; # Added 2024-06-13
-  apacheKafka_3_6 = throw "apacheKafka_2_8 through _3_6 have been removed from nixpkgs as outdated"; # Added 2024-11-27
+  apacheKafka_3_5 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2024-06-13
+  apacheKafka_3_6 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2024-11-27
+  apacheKafka_3_7 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apacheKafka_3_8 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
   antimicroX = throw "'antimicroX' has been renamed to/replaced by 'antimicrox'"; # Converted to throw 2024-10-17
   apacheAnt = ant; # Added 2024-11-28
   apparmor-kernel-patches = throw "'apparmor-kernel-patches' has been removed as they were unmaintained, irrelevant and effectively broken"; # Added 2025-04-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50c4219f2dfa..0e590ce38438 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6333,8 +6333,6 @@ with pkgs;
   antlr = antlr4;
 
   inherit (callPackages ../servers/apache-kafka { })
-    apacheKafka_3_7
-    apacheKafka_3_8
     apacheKafka_3_9
     apacheKafka_4_0
     apacheKafka_4_1
