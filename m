From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confluent-kafka: disable racy test
Date: Sun, 08 Mar 2026 14:17:50 +0000
Message-ID: <497914.patch.c6b84b92aebc@nixpkgs.nixlore.dev>
In-Reply-To: <497914@nixpkgs.nixlore.dev>
References: <497914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497914/commits/c6b84b92aebc5b86c6cabe28207d82ea42bc849e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confluent-kafka/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 291d861bd954..24e3fd374d86 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -112,6 +112,8 @@ buildPythonPackage rec {
     "tests/schema_registry/_sync/test_config.py"
     # crashes the test runner on shutdown
     "tests/test_kafka_error.py"
+    # stats_cb can raise during consumer.close() causing race-condition
+    "tests/test_Consumer.py::test_callback_exception_no_system_error"
   ];
 
   meta = {
