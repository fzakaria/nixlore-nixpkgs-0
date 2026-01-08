From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] python3Packages.opentelemetry-instrumentation-sqlite3: init
Date: Thu, 08 Jan 2026 09:39:41 +0000
Message-ID: <478011.patch.880185d00d4a@nixpkgs.nixlore.dev>
In-Reply-To: <478011@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011/commits/880185d00d4a8a12392f4f4095c0615e3b46c51e
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
new file mode 100644
index 000000000000..5e4901083006
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  pythonOlder,
+  hatchling,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-dbapi,
+  opentelemetry-test-utils,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  inherit (opentelemetry-instrumentation) version src;
+  pname = "opentelemetry-instrumentation-sqlite3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlite3";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    opentelemetry-instrumentation
+    opentelemetry-instrumentation-dbapi
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.sqlite3" ];
+
+  meta = opentelemetry-instrumentation.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-sqlite3";
+    description = "OpenTelemetry Instrumentation for Django";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51acc9e22563..86e420bf73d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11662,6 +11662,10 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-instrumentation-sqlalchemy
       { };
 
+  opentelemetry-instrumentation-sqlite3 =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-sqlite3
+      { };
+
   opentelemetry-instrumentation-system-metrics =
     callPackage ../development/python-modules/opentelemetry-instrumentation-system-metrics
       { };
