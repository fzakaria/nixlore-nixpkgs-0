From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aio-pika: 9.5.8 -> 9.6.2
Date: Mon, 27 Apr 2026 14:24:36 +0000
Message-ID: <514046.patch.f9ba31af4ebc@nixpkgs.nixlore.dev>
In-Reply-To: <514046@nixpkgs.nixlore.dev>
References: <514046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514046/commits/f9ba31af4ebc45c1a18dfeb43a14ff391a2ed422
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/aio-pika/compare/9.5.8...9.6.2

Changelog: https://github.com/mosquito/aio-pika/blob/9.6.2/CHANGELOG.md
---
 .../python-modules/aio-pika/default.nix       | 52 +++++--------------
 1 file changed, 12 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index d8fb770699ce..c795828767e3 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -1,67 +1,39 @@
 {
   lib,
-  aiomisc-pytest,
   aiormq,
   buildPythonPackage,
-  docker,
   fetchFromGitHub,
-  pamqp,
-  poetry-core,
-  pytestCheckHook,
-  shortuuid,
-  testcontainers,
-  wrapt,
+  uv-build,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "aio-pika";
-  version = "9.5.8";
+  version = "9.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = version;
-    hash = "sha256-0jVxgU+r/d2n4YO5/YAZrZUWDCAlZldBshCGpcEV/sQ=";
+    hash = "sha256-N5MjFIolMRTTn4aV1NskBwonB/8FSuEZETumUrAa02Y=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.26,<0.10.0" uv_build
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [
     aiormq
     yarl
   ];
 
-  nativeCheckInputs = [
-    aiomisc-pytest
-    docker
-    pamqp
-    pytestCheckHook
-    shortuuid
-    testcontainers
-    wrapt
-  ];
-
-  disabledTests = [
-    # Tests attempt to connect to a RabbitMQ server
-    "test_connection_interleave"
-    "test_connection_happy_eyeballs_delay"
-    "test_robust_connection_interleave"
-    "test_robust_connection_happy_eyeballs_delay"
-  ];
-
-  disabledTestPaths = [
-    # Tests attempt to connect to a RabbitMQ server
-    "tests/test_amqp.py"
-    "tests/test_amqp_robust.py"
-    "tests/test_amqp_robust_proxy.py"
-    "tests/test_amqps.py"
-    "tests/test_master.py"
-    "tests/test_memory_leak.py"
-    "tests/test_rpc.py"
-    "tests/test_types.py"
-  ];
+  # Tests require running a RabbitMQ server.
+  # They rely on having AMQP_URL set or running Docker.
+  doCheck = false;
 
   pythonImportsCheck = [ "aio_pika" ];
 
