From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.opentelemetry-instrumentation-structlog: init at 0.65b0
Date: Tue, 08 Sep 2026 10:46:48 +0000
Message-ID: <561224.patch.ee16716f7668@nixpkgs.nixlore.dev>
In-Reply-To: <561224@nixpkgs.nixlore.dev>
References: <561224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561224/commits/ee16716f766805051e11e064df684067e598a65c
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-structlog/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-structlog/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-structlog/default.nix
new file mode 100644
index 000000000000..cfc85760d9b4
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-structlog/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  structlog,
+  hatchling,
+  opentelemetry-api,
+  opentelemetry-instrumentation,
+  opentelemetry-semantic-conventions,
+  opentelemetry-test-utils,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  inherit (opentelemetry-instrumentation) version src;
+  pname = "opentelemetry-instrumentation-structlog";
+  pyproject = true;
+
+  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-structlog";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    structlog
+    opentelemetry-instrumentation
+    opentelemetry-api
+    opentelemetry-semantic-conventions
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.structlog" ];
+
+  meta = opentelemetry-instrumentation.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-structlog";
+    description = "structlog instrumentation for OpenTelemetry";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28bc163dd195..7b9b41d8e3f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12734,6 +12734,10 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-instrumentation-sqlite3
       { };
 
+  opentelemetry-instrumentation-structlog =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-structlog
+      { };
+
   opentelemetry-instrumentation-system-metrics =
     callPackage ../development/python-modules/opentelemetry-instrumentation-system-metrics
       { };
