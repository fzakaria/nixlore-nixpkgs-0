From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.confluent-kafka: 2.11.0 -> 2.11.1
Date: Tue, 02 Sep 2025 06:21:39 +0000
Message-ID: <439434.patch.4970609bf348@nixpkgs.nixlore.dev>
In-Reply-To: <439434@nixpkgs.nixlore.dev>
References: <439434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439434/commits/4970609bf348999c8c4825826791cc98feee24a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/confluent-kafka/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 7b19da5033d5..0aeb5535f799 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "confluent-kafka";
-  version = "2.11.0";
+  version = "2.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     owner = "confluentinc";
     repo = "confluent-kafka-python";
     tag = "v${version}";
-    hash = "sha256-s4UeuFXieyUcFJsYHTaJBKfUssYZ7mt4YoHgXN7bZKI=";
+    hash = "sha256-WpvWv6UG7T0yJ1ZKZweHbWjh+C0PbEIYbbMAS4yyhzg=";
   };
 
   buildInputs = [ rdkafka ];
@@ -82,6 +82,7 @@ buildPythonPackage rec {
       authlib
       cachetools
       httpx
+      orjson
     ];
   };
 
@@ -111,7 +112,7 @@ buildPythonPackage rec {
     "tests/schema_registry/_async/test_config.py"
     "tests/schema_registry/_sync/test_config.py"
     # crashes the test runner on shutdown
-    "tests/test_KafkaError.py"
+    "tests/test_kafka_error.py"
   ];
 
   meta = with lib; {
