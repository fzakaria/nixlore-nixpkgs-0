From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] apacheKafka: 3_9: drop
Date: Tue, 07 Jul 2026 15:51:59 +0000
Message-ID: <539312.patch.bdd8d880ac98@nixpkgs.nixlore.dev>
In-Reply-To: <539312@nixpkgs.nixlore.dev>
References: <539312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539312/commits/bdd8d880ac98629765f18ba7f30e20a92e0486f4
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka/base.nix            | 4 ----
 pkgs/servers/apache-kafka/3_9.nix     | 5 -----
 pkgs/servers/apache-kafka/default.nix | 1 -
 pkgs/top-level/aliases.nix            | 5 +++--
 pkgs/top-level/all-packages.nix       | 1 -
 5 files changed, 3 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/servers/apache-kafka/3_9.nix

diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index cabd82b4dff5..6bb682c8cbeb 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -115,10 +115,6 @@ let
 in
 with pkgs;
 {
-  kafka_3_9 = makeKafkaTest "kafka_3_9" {
-    kafkaPackage = apacheKafka_3_9;
-    mode = "zookeeper";
-  };
   kafka_4_0 = makeKafkaTest "kafka_4_0" { kafkaPackage = apacheKafka_4_0; };
   kafka_4_1 = makeKafkaTest "kafka_4_1" { kafkaPackage = apacheKafka_4_1; };
   kafka_4_2 = makeKafkaTest "kafka_4_2" { kafkaPackage = apacheKafka_4_2; };
diff --git a/pkgs/servers/apache-kafka/3_9.nix b/pkgs/servers/apache-kafka/3_9.nix
deleted file mode 100644
index e59ccd11df23..000000000000
--- a/pkgs/servers/apache-kafka/3_9.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./generic.nix {
-  kafkaVersion = "3.9.2";
-  scalaVersion = "2.13";
-  hash = "sha256-1dlRwiSE+aCQiwVWO8gKBC3pd53x4GqJ930nzrX2gyM=";
-}
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index ad23f5dd4a19..de66f7919410 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -4,5 +4,4 @@
   apacheKafka_4_2 = callPackage ./4_2.nix { };
   apacheKafka_4_1 = callPackage ./4_1.nix { };
   apacheKafka_4_0 = callPackage ./4_0.nix { };
-  apacheKafka_3_9 = callPackage ./3_9.nix { };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00f380fd1d25..cdffb80cddcb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -308,8 +308,9 @@ mapAliases {
   antlr4_8 = throw "antlr4_8 has been removed. Consider using a more recent version of antlr4"; # Added 2025-10-20
   ao = throw "'ao' has been renamed to/replaced by 'libfive'"; # Converted to throw 2025-10-27
   apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
-  apacheKafka_3_7 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
-  apacheKafka_3_8 = throw "apacheKafka_2_8 through _3_8 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apacheKafka_3_7 = throw "apacheKafka_2_8 through _3_9 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apacheKafka_3_8 = throw "apacheKafka_2_8 through _3_9 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apacheKafka_3_9 = throw "apacheKafka_2_8 through _3_9 have been removed from nixpkgs as outdated"; # Added 2026-07-07
   apmplanner2 = throw "'apmplanner2' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   apple-sdk_11 = throw "apple-sdk_11 was removed as Nixpkgs no longer supports macOS 11; see the 25.11 release notes"; # Added 2025-05-10
   apple-sdk_12 = throw "apple-sdk_12 was removed as Nixpkgs no longer supports macOS 12; see the 25.11 release notes"; # Added 2025-05-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7343286e5529..b2730415d880 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4823,7 +4823,6 @@ with pkgs;
   antlr = antlr4;
 
   inherit (callPackages ../servers/apache-kafka { })
-    apacheKafka_3_9
     apacheKafka_4_0
     apacheKafka_4_1
     apacheKafka_4_2
