From: "Gaurav Narula" <gaurav_narula2@apple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apacheKafka: 4_1: drop
Date: Sat, 24 Oct 2026 00:10:18 +0000
Message-ID: <578100.patch.77bf7a57f6b1@nixpkgs.nixlore.dev>
In-Reply-To: <578100@nixpkgs.nixlore.dev>
References: <578100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578100/commits/77bf7a57f6b1c7c9e5e16b61695f0069e68ea8f8
X-GitHub-Login: gaurav-narula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka/base.nix            | 1 -
 pkgs/servers/apache-kafka/4_1.nix     | 5 -----
 pkgs/servers/apache-kafka/default.nix | 1 -
 pkgs/top-level/aliases.nix            | 9 +++++----
 pkgs/top-level/all-packages.nix       | 1 -
 5 files changed, 5 insertions(+), 12 deletions(-)
 delete mode 100644 pkgs/servers/apache-kafka/4_1.nix

diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index 412ff2c360b9..9d806e62a878 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -87,7 +87,6 @@ let
 in
 with pkgs;
 {
-  kafka_4_1 = makeKafkaTest "kafka_4_1" { kafkaPackage = apacheKafka_4_1; };
   kafka_4_2 = makeKafkaTest "kafka_4_2" { kafkaPackage = apacheKafka_4_2; };
   kafka_4_3 = makeKafkaTest "kafka_4_3" { kafkaPackage = apacheKafka_4_3; };
   kafka_4_4 = makeKafkaTest "kafka_4_4" { kafkaPackage = apacheKafka_4_4; };
diff --git a/pkgs/servers/apache-kafka/4_1.nix b/pkgs/servers/apache-kafka/4_1.nix
deleted file mode 100644
index cf78bf39e3e6..000000000000
--- a/pkgs/servers/apache-kafka/4_1.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-import ./generic.nix {
-  kafkaVersion = "4.1.2";
-  scalaVersion = "2.13";
-  hash = "sha256-GHleC5qJ3g7YRDrYM2Xib2QHgTr+xP4TnBrLDDNk5tw=";
-}
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 60e731baa1cd..4f75b628af54 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -3,5 +3,4 @@
   apacheKafka_4_4 = callPackage ./4_4.nix { };
   apacheKafka_4_3 = callPackage ./4_3.nix { };
   apacheKafka_4_2 = callPackage ./4_2.nix { };
-  apacheKafka_4_1 = callPackage ./4_1.nix { };
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fd0672cd662e..4f3bc1032dd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -333,10 +333,11 @@ mapAliases {
   ao = throw "'ao' has been renamed to/replaced by 'libfive'"; # Converted to throw 2025-10-27
   aocd = throw "'aocd' has been renamed to 'advent-of-code-data'"; # Added 2026-10-10
   apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
-  apacheKafka_3_7 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2025-09-27
-  apacheKafka_3_8 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2025-09-27
-  apacheKafka_3_9 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2026-07-07
-  apacheKafka_4_0 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2026-07-07
+  apacheKafka_3_7 = throw "apacheKafka_2_8 through _4_1 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apacheKafka_3_8 = throw "apacheKafka_2_8 through _4_1 have been removed from nixpkgs as outdated"; # Added 2025-09-27
+  apacheKafka_3_9 = throw "apacheKafka_2_8 through _4_1 have been removed from nixpkgs as outdated"; # Added 2026-07-07
+  apacheKafka_4_0 = throw "apacheKafka_2_8 through _4_1 have been removed from nixpkgs as outdated"; # Added 2026-07-07
+  apacheKafka_4_1 = throw "apacheKafka_2_8 through _4_1 have been removed from nixpkgs as outdated"; # Added 2026-10-23
   apfel-llm = throw "'apfel-llm' has been removed as it is unmaintained upstream."; # Added 2026-11-16
   apmplanner2 = throw "'apmplanner2' has been removed as it depends on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   apparmor-teardown = warnAlias "'apparmor-teardown' has been replaced by 'apparmor-init', which more closely follows intended teardown procedures." apparmor-init; # Added 2026-07-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78056cfc05b4..49985968a6ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4387,7 +4387,6 @@ with pkgs;
   antlr = antlr4;
 
   inherit (callPackages ../servers/apache-kafka { })
-    apacheKafka_4_1
     apacheKafka_4_2
     apacheKafka_4_3
     apacheKafka_4_4
