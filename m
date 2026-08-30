From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-instrumentation-aio-pika: init at 0.64b0
Date: Sun, 30 Aug 2026 14:33:32 +0000
Message-ID: <558061.patch.e1c6e1ec4cff@nixpkgs.nixlore.dev>
In-Reply-To: <558061@nixpkgs.nixlore.dev>
References: <558061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558061/commits/e1c6e1ec4cff2d558d898885ddaa1f3443fac615
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on aiormq being fixed (nixpkgs#557968): tests pull in
aio-pika -> aiormq.

Assisted-by: Claude Code (Sonnet 5)
---
 .../default.nix                               | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix
new file mode 100644
index 000000000000..2b76aded59fb
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-aio-pika/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  opentelemetry-instrumentation,
+  hatchling,
+  opentelemetry-api,
+  opentelemetry-semantic-conventions,
+  wrapt,
+  aio-pika,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  inherit (opentelemetry-instrumentation) version src;
+  pname = "opentelemetry-instrumentation-aio-pika";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-aio-pika";
+
+  # Upstream hasn't released a version supporting aio-pika>=10 yet; a fix is
+  # open upstream (verified working against 10.0.1 by its author) but not
+  # yet merged: https://github.com/open-telemetry/opentelemetry-python-contrib/pull/4998
+  pythonRelaxDeps = [ "aio_pika" ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
+    wrapt
+  ];
+
+  optional-dependencies = {
+    instruments = [
+      aio-pika
+    ];
+  };
+
+  nativeCheckInputs = [
+    aio-pika
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "opentelemetry.instrumentation.aio_pika" ];
+  meta = opentelemetry-instrumentation.meta // {
+    description = "OpenTelemetry aio-pika instrumentation";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-aio-pika";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33447fd4ffaa..11f4097b7fef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12737,6 +12737,10 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-instrumentation
       { };
 
+  opentelemetry-instrumentation-aio-pika =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-aio-pika
+      { };
+
   opentelemetry-instrumentation-aiohttp-client =
     callPackage ../development/python-modules/opentelemetry-instrumentation-aiohttp-client
       { };
