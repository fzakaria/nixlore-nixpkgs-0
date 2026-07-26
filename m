From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.confluent-kafka: sort inputs
Date: Sun, 26 Jul 2026 06:21:55 +0000
Message-ID: <545857.patch.5fc1dcb88b3a@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857/commits/5fc1dcb88b3aa8ed4809d313d89871cd7e1ea4f7
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../confluent-kafka/default.nix               | 49 +++++++++++++------
 1 file changed, 33 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 638a9a95c122..3ec227e17363 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -1,36 +1,53 @@
 {
   lib,
-  attrs,
-  authlib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # buildInputs
+  rdkafka,
+
+  # build-system
+  setuptools,
+
+  # optional-dependencies
+  # avro:
   avro,
+  fastavro,
+  requests,
+  # json-fast:
+  orjson,
+  # json:
+  jsonschema,
+  pyrsistent,
+  # oauthbearer-aws:
+  boto3,
+  # protobuf:
+  protobuf,
+  # rules:
   azure-identity,
   azure-keyvault-keys,
-  boto3,
-  buildPythonPackage,
-  cachetools,
   cel-python,
-  certifi,
-  fastavro,
-  fetchFromGitHub,
   google-auth,
   google-api-core,
   google-cloud-kms,
   google-re2,
   hvac,
+  pyyaml,
+  # schema-registry:
+  attrs,
+  authlib,
+  cachetools,
+  certifi,
   httpx,
-  jsonschema,
-  orjson,
-  protobuf,
+
+  # tests
   pyflakes,
-  pyrsistent,
   pytest-asyncio,
   pytestCheckHook,
-  pyyaml,
-  rdkafka,
-  requests,
   requests-mock,
   respx,
-  setuptools,
+
+  # passthru
   nix-update-script,
 }:
 
