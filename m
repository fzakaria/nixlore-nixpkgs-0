From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.opentelemetry-distro: init at 0.55b0
Date: Wed, 12 Nov 2025 13:48:26 +0000
Message-ID: <460928.patch.81fba9fd680b@nixpkgs.nixlore.dev>
In-Reply-To: <460928@nixpkgs.nixlore.dev>
References: <460928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460928/commits/81fba9fd680beea90bc8659e9cf4f70eac41c6eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-distro/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-distro/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-distro/default.nix b/pkgs/development/python-modules/opentelemetry-distro/default.nix
new file mode 100644
index 000000000000..8d764a5bef34
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-distro/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  opentelemetry-instrumentation,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  opentelemetry-api,
+  opentelemetry-sdk,
+
+  # tests
+  opentelemetry-test-utils,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "opentelemetry-distro";
+  inherit (opentelemetry-instrumentation) src version;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/opentelemetry-distro";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    opentelemetry-api
+    opentelemetry-instrumentation
+    opentelemetry-sdk
+  ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "opentelemetry.distro" ];
+
+  passthru.updateScript = opentelemetry-api.updateScript;
+
+  meta = opentelemetry-instrumentation.meta // {
+    description = "OpenTelemetry Python Distro";
+    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-distro";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 528ea1a3185a..463ebbbae93d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11150,6 +11150,8 @@ self: super: with self; {
 
   opentelemetry-api = callPackage ../development/python-modules/opentelemetry-api { };
 
+  opentelemetry-distro = callPackage ../development/python-modules/opentelemetry-distro { };
+
   opentelemetry-exporter-otlp =
     callPackage ../development/python-modules/opentelemetry-exporter-otlp
       { };
