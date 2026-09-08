From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.opentelemetry-propagator-b3: init at 1.44.0
Date: Tue, 08 Sep 2026 10:46:49 +0000
Message-ID: <561224.patch.95bc5d306c7f@nixpkgs.nixlore.dev>
In-Reply-To: <561224@nixpkgs.nixlore.dev>
References: <561224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561224/commits/95bc5d306c7f13ecf7dbe6544ce28c93b3d8b6c1
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-propagator-b3/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-propagator-b3/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-propagator-b3/default.nix b/pkgs/development/python-modules/opentelemetry-propagator-b3/default.nix
new file mode 100644
index 000000000000..f4c43359eefa
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-propagator-b3/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  hatchling,
+  typing-extensions,
+  opentelemetry-api,
+  opentelemetry-instrumentation,
+  opentelemetry-test-utils,
+  pytestCheckHook,
+  requests,
+  pytest-benchmark,
+}:
+
+buildPythonPackage {
+  inherit (opentelemetry-api) version src;
+  pname = "opentelemetry-propagator-b3";
+  pyproject = true;
+
+  sourceRoot = "${opentelemetry-api.src.name}/propagator/opentelemetry-propagator-b3";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    typing-extensions
+    opentelemetry-api
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+    pytest-benchmark
+    requests
+  ];
+
+  pytestFlags = [ "--benchmark-disable" ];
+
+  pythonImportsCheck = [ "opentelemetry.propagators.b3" ];
+
+  meta = opentelemetry-instrumentation.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python/blob/main/propagator/opentelemetry-propagator-b3";
+    description = "B3 Propagator for OpenTelemetry";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b9b41d8e3f7..38bb722a1e3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12758,6 +12758,10 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-propagator-aws-xray
       { };
 
+  opentelemetry-propagator-b3 =
+    callPackage ../development/python-modules/opentelemetry-propagator-b3
+      { };
+
   opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto { };
 
   opentelemetry-resourcedetector-gcp =
