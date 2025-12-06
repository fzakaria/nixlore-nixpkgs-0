From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.kombu: 5.5.4 -> 5.6.1
Date: Sat, 06 Dec 2025 17:51:56 +0000
Message-ID: <468482.patch.91e8779c41d8@nixpkgs.nixlore.dev>
In-Reply-To: <468482@nixpkgs.nixlore.dev>
References: <468482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468482/commits/91e8779c41d804e464a34176500134fe0ab87470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/celery/kombu/compare/v5.5.4...v5.6.1

Changelog: https://github.com/celery/kombu/blob/v5.6.1/Changelog.rst
---
 .../python-modules/kombu/default.nix          | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/kombu/default.nix b/pkgs/development/python-modules/kombu/default.nix
index b5878244d4c7..9c014b9683c3 100644
--- a/pkgs/development/python-modules/kombu/default.nix
+++ b/pkgs/development/python-modules/kombu/default.nix
@@ -7,23 +7,23 @@
   boto3,
   buildPythonPackage,
   confluent-kafka,
-  fetchPypi,
+  fetchFromGitHub,
   google-cloud-pubsub,
   google-cloud-monitoring,
+  grpcio,
   hypothesis,
   kazoo,
   msgpack,
   packaging,
+  protobuf,
   pycurl,
   pymongo,
   #, pyro4
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   redis,
   setuptools,
   sqlalchemy,
-  typing-extensions,
   tzdata,
   urllib3,
   vine,
@@ -31,25 +31,24 @@
 
 buildPythonPackage rec {
   pname = "kombu";
-  version = "5.5.4";
+  version = "5.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-iGYAFoJ16+rak7iI6DE1L+V4FoNC8NHVgz2Iug2Ec2M=";
+  src = fetchFromGitHub {
+    owner = "celery";
+    repo = "kombu";
+    tag = "v${version}";
+    hash = "sha256-kywPcWhc+iMh4OOH8gobA6NFismRvihgNMcxxw+2p/4=";
   };
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     amqp
     packaging
     tzdata
     vine
-  ]
-  ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+  ];
 
   optional-dependencies = {
     msgpack = [ msgpack ];
@@ -72,6 +71,8 @@ buildPythonPackage rec {
     gcpubsub = [
       google-cloud-pubsub
       google-cloud-monitoring
+      grpcio
+      protobuf
     ];
     # pyro4 doesn't support Python 3.11
     #pyro = [
