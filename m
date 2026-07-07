From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] apacheKafka: 4_3: init at 4.3.1
Date: Tue, 07 Jul 2026 15:51:58 +0000
Message-ID: <539312.patch.3c1a27df5929@nixpkgs.nixlore.dev>
In-Reply-To: <539312@nixpkgs.nixlore.dev>
References: <539312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539312/commits/3c1a27df5929fca7fb0d60303bab0383ad5834ab
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kafka/base.nix            | 1 +
 pkgs/servers/apache-kafka/4_3.nix     | 5 +++++
 pkgs/servers/apache-kafka/default.nix | 1 +
 pkgs/servers/apache-kafka/generic.nix | 3 +++
 pkgs/top-level/all-packages.nix       | 3 ++-
 5 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/apache-kafka/4_3.nix

diff --git a/nixos/tests/kafka/base.nix b/nixos/tests/kafka/base.nix
index 678a28c31413..cabd82b4dff5 100644
--- a/nixos/tests/kafka/base.nix
+++ b/nixos/tests/kafka/base.nix
@@ -122,5 +122,6 @@ with pkgs;
   kafka_4_0 = makeKafkaTest "kafka_4_0" { kafkaPackage = apacheKafka_4_0; };
   kafka_4_1 = makeKafkaTest "kafka_4_1" { kafkaPackage = apacheKafka_4_1; };
   kafka_4_2 = makeKafkaTest "kafka_4_2" { kafkaPackage = apacheKafka_4_2; };
+  kafka_4_3 = makeKafkaTest "kafka_4_3" { kafkaPackage = apacheKafka_4_3; };
   kafka = makeKafkaTest "kafka" { kafkaPackage = apacheKafka; };
 }
diff --git a/pkgs/servers/apache-kafka/4_3.nix b/pkgs/servers/apache-kafka/4_3.nix
new file mode 100644
index 000000000000..766f40017bc4
--- /dev/null
+++ b/pkgs/servers/apache-kafka/4_3.nix
@@ -0,0 +1,5 @@
+import ./generic.nix {
+  kafkaVersion = "4.3.1";
+  scalaVersion = "2.13";
+  hash = "sha256-8Rgyiy0FNJc1DVvv2CwI23/9cQMn/1KUPdXKqhsl2yE=";
+}
diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 807790184f2f..ad23f5dd4a19 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -1,5 +1,6 @@
 { callPackage }:
 {
+  apacheKafka_4_3 = callPackage ./4_3.nix { };
   apacheKafka_4_2 = callPackage ./4_2.nix { };
   apacheKafka_4_1 = callPackage ./4_1.nix { };
   apacheKafka_4_0 = callPackage ./4_0.nix { };
diff --git a/pkgs/servers/apache-kafka/generic.nix b/pkgs/servers/apache-kafka/generic.nix
index caed500306f3..54ad47c9d4b6 100644
--- a/pkgs/servers/apache-kafka/generic.nix
+++ b/pkgs/servers/apache-kafka/generic.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
     inherit hash;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
     jre
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 075a6b9b2a72..7343286e5529 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4827,9 +4827,10 @@ with pkgs;
     apacheKafka_4_0
     apacheKafka_4_1
     apacheKafka_4_2
+    apacheKafka_4_3
     ;
 
-  apacheKafka = apacheKafka_4_2;
+  apacheKafka = apacheKafka_4_3;
 
   libastyle = astyle.override { asLibrary = true; };
 
