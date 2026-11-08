From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-analytics-admin: init at 0.30.2
Date: Sun, 08 Nov 2026 22:34:19 +0000
Message-ID: <585154.patch.89b6e2315cd2@nixpkgs.nixlore.dev>
In-Reply-To: <585154@nixpkgs.nixlore.dev>
References: <585154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585154/commits/89b6e2315cd220b668810d49a29a90837c4dd92e
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-analytics-admin/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-analytics-admin/default.nix

diff --git a/pkgs/development/python-modules/google-analytics-admin/default.nix b/pkgs/development/python-modules/google-analytics-admin/default.nix
new file mode 100644
index 000000000000..d1d07aa2d3bb
--- /dev/null
+++ b/pkgs/development/python-modules/google-analytics-admin/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  google-api-core,
+  google-auth,
+  grpcio,
+  proto-plus,
+  protobuf,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "google-analytics-admin";
+  version = "0.30.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-analytics-admin-v${finalAttrs.version}";
+    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/google-analytics-admin";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    google-api-core
+    google-auth
+    grpcio
+    proto-plus
+    protobuf
+  ]
+  ++ google-api-core.optional-dependencies.grpc;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "google.analytics.admin"
+    "google.analytics.admin_v1beta"
+  ];
+
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+  };
+
+  meta = {
+    description = "Python Client for Google Analytics Admin";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-analytics-admin";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${finalAttrs.src.tag}/packages/google-analytics-admin/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dshatz ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebb6b0ca8d29..72501c347840 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7062,6 +7062,8 @@ self: super: with self; {
 
   google-air-quality-api = callPackage ../development/python-modules/google-air-quality-api { };
 
+  google-analytics-admin = callPackage ../development/python-modules/google-analytics-admin { };
+
   google-api-core = callPackage ../development/python-modules/google-api-core { };
 
   google-api-python-client = callPackage ../development/python-modules/google-api-python-client { };
