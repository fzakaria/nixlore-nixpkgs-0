From: "Gaurav Narula" <gaurav_narula2@apple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apacheKafka: 4_4: init at 4.4.0
Date: Sat, 24 Oct 2026 00:10:17 +0000
Message-ID: <578100.patch.65d35cdecce0@nixpkgs.nixlore.dev>
In-Reply-To: <578100@nixpkgs.nixlore.dev>
References: <578100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578100/commits/65d35cdecce0fab912806c35cd518aa0192bceef
X-GitHub-Login: gaurav-narula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka/base.nix            | 1 +
 pkgs/servers/apache-kafka/4_4.nix     | 5 +++++
 pkgs/servers/apache-kafka/default.nix | 1 +
 pkgs/top-level/all-packages.nix       | 3 ++-
 4 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/apache-kafka/4_4.nix

diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index f7bce7f79cf7..412ff2c360b9 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -90,5 +90,6 @@ with pkgs;
   kafka_4_1 = makeKafkaTest "kafka_4_1" { kafkaPackage = apacheKafka_4_1; };
   kafka_4_2 = makeKafkaTest "kafka_4_2" { kafkaPackage = apacheKafka_4_2; };
   kafka_4_3 = makeKafkaTest "kafka_4_3" { kafkaPackage = apacheKafka_4_3; };
+  kafka_4_4 = makeKafkaTest "kafka_4_4" { kafkaPackage = apacheKafka_4_4; };
   kafka = makeKafkaTest "kafka" { kafkaPackage = apacheKafka; };
 }
diff --git a/pkgs/servers/apache-kafka/4_4.nix b/pkgs/servers/apache-kafka/4_4.nix
new file mode 100644
index 000000000000..c1fc238c8aa8
--- /dev/null
+++ b/pkgs/servers/apache-kafka/4_4.nix
@@ -0,0 +1,5 @@
+import ./generic.nix {
+  kafkaVersion = "4.4.0";
+  scalaVersion = "2.13";
+  hash = "sha256-XUbfFujb0ij+2Dw+b8QwaRbPPZFWGEp/wkYumtlxGn0=";
+}
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 8cd63a0e5611..60e731baa1cd 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -1,5 +1,6 @@
 { callPackage }:
 {
+  apacheKafka_4_4 = callPackage ./4_4.nix { };
   apacheKafka_4_3 = callPackage ./4_3.nix { };
   apacheKafka_4_2 = callPackage ./4_2.nix { };
   apacheKafka_4_1 = callPackage ./4_1.nix { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c9cc117a231..78056cfc05b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4390,9 +4390,10 @@ with pkgs;
     apacheKafka_4_1
     apacheKafka_4_2
     apacheKafka_4_3
+    apacheKafka_4_4
     ;
 
-  apacheKafka = apacheKafka_4_3;
+  apacheKafka = apacheKafka_4_4;
 
   libastyle = astyle.override { asLibrary = true; };
 
