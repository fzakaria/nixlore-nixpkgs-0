From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.opentelemetry-exporter-http-transport: init at 0.64b0
Date: Fri, 06 Nov 2026 00:27:38 +0000
Message-ID: <583829.patch.ddeb99aa6a04@nixpkgs.nixlore.dev>
In-Reply-To: <583829@nixpkgs.nixlore.dev>
References: <583829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583829/commits/ddeb99aa6a04ae24179c33b872accb2a5fb2c2ad
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77571904ad99d7f4738cd4deb3c48cb71e0f7a86)
---
 .../default.nix                               | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
new file mode 100644
index 000000000000..0ca852844490
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  opentelemetry-api,
+  opentelemetry-instrumentation,
+
+  # optional-dependencies
+  requests,
+  urllib3,
+
+  # tests
+  mocket,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "opentelemetry-exporter-http-transport";
+  # This package is in the same repository as `opentelemetry-api`,
+  # but its version is synchronized with `opentelemetry-instrumentation` in another repository.
+  inherit (opentelemetry-instrumentation) version;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  inherit (opentelemetry-api) src;
+
+  sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-http-transport";
+
+  build-system = [ hatchling ];
+
+  dependencies = [ opentelemetry-api ];
+
+  optional-dependencies = {
+    requests = [ requests ];
+    urllib3 = [ urllib3 ];
+  };
+
+  pythonImportsCheck = [ "opentelemetry.exporter.http.transport" ];
+
+  nativeCheckInputs = [
+    mocket
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = opentelemetry-api.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-http-transport";
+    description = "Pluggable HTTP transports for OpenTelemetry exporters";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74221c76a412..4a1350e98c63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11839,6 +11839,10 @@ self: super: with self; {
 
   opentelemetry-distro = callPackage ../development/python-modules/opentelemetry-distro { };
 
+  opentelemetry-exporter-http-transport =
+    callPackage ../development/python-modules/opentelemetry-exporter-http-transport
+      { };
+
   opentelemetry-exporter-otlp =
     callPackage ../development/python-modules/opentelemetry-exporter-otlp
       { };
