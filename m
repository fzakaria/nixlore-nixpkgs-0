From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pika: 1.3.2 -> 1.5.1 (#590375)
Date: Thu, 03 Dec 2026 20:39:50 +0000
Message-ID: <597203.patch.1febdfaf37a0@nixpkgs.nixlore.dev>
In-Reply-To: <597203@nixpkgs.nixlore.dev>
References: <597203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597203/commits/1febdfaf37a053c028d22076dd2109c9ab4a9c1c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/pika/default.nix           | 42 ++++++++-----------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pika/default.nix b/pkgs/development/python-modules/pika/default.nix
index 2d01a7e115f6..fc631c53214d 100644
--- a/pkgs/development/python-modules/pika/default.nix
+++ b/pkgs/development/python-modules/pika/default.nix
@@ -12,21 +12,23 @@
   tornado,
 
   # tests
-  nose2,
-  mock,
+  packaging,
+  pytest-timeout,
+  pytestCheckHook,
+  typing-extensions,
 
 }:
 
 buildPythonPackage rec {
   pname = "pika";
-  version = "1.3.2";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pika";
     repo = "pika";
     tag = version;
-    hash = "sha256-60Z+y3YXazUghfnOy4e7HzM18iju5m5OEt4I3Wg6ty4=";
+    hash = "sha256-PEQEIQdl1Aztiho6mYLGsA3iZE+6vBOfwYCm8GBhr8g=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -38,29 +40,21 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    nose2
-    mock
+    packaging
+    pytest-timeout
+    pytestCheckHook
+    typing-extensions
   ];
 
-  postPatch = ''
-    # don't stop at first test failure
-    # don't run acceptance tests because they access the network
-    # don't report test coverage
-    substituteInPlace nose2.cfg \
-      --replace "stop = 1" "stop = 0" \
-      --replace "tests=tests/unit,tests/acceptance" "tests=tests/unit" \
-      --replace "with-coverage = 1" "with-coverage = 0"
-  '';
-
-  doCheck = false; # tests require rabbitmq instance, unsure how to skip
-
-  checkPhase = ''
-    runHook preCheck
-
-    PIKA_TEST_TLS=true nose2 -v
+  disabledTestPaths = [
+    # needs a running RabbitMQ broker
+    "tests/acceptance"
+    # test upstream's release and benchmark tooling, which needs git
+    "tests/unit/release_sandbox_tests.py"
+    "tests/unit/benchmark_prefilled_drain_tests.py::MaterializeTests"
+  ];
 
-    runHook postCheck
-  '';
+  pythonImportsCheck = [ "pika" ];
 
   meta = {
     changelog = "https://github.com/pika/pika/releases/tag/${version}";
