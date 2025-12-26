From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.google-cloud-run: init at 0.13.0
Date: Fri, 26 Dec 2025 09:13:16 +0000
Message-ID: <474283.patch.a1d34fb2ccc3@nixpkgs.nixlore.dev>
In-Reply-To: <474283@nixpkgs.nixlore.dev>
References: <474283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474283/commits/a1d34fb2ccc3de0cf04bb1f6e5aa5bfb49f1c3c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Cloud Run API client library

https://pypi.org/project/google-cloud-run/
---
 .../google-cloud-run/default.nix              | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-run/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-run/default.nix b/pkgs/development/python-modules/google-cloud-run/default.nix
new file mode 100644
index 000000000000..26d895b62960
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-run/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  google-api-core,
+  google-auth,
+  grpc-google-iam-v1,
+  grpcio,
+  proto-plus,
+  protobuf,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-run";
+  version = "0.13.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "google_cloud_run";
+    inherit version;
+    hash = "sha256-l1NK1206LCBH0STAoKKUpIIvzCQzHroPKUyt+xk8Sa0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    google-api-core
+    google-auth
+    grpc-google-iam-v1
+    grpcio
+    proto-plus
+    protobuf
+  ];
+
+  # Tests are only available in the google-cloud-python monorepo
+  doCheck = false;
+
+  pythonImportsCheck = [ "google.cloud.run" ];
+
+  meta = {
+    description = "Google Cloud Run API client library";
+    homepage = "https://pypi.org/project/google-cloud-run/";
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-run-v${version}/packages/google-cloud-run/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3f78755ab6e..1501047406c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6316,6 +6316,8 @@ self: super: with self; {
     callPackage ../development/python-modules/google-cloud-resource-manager
       { };
 
+  google-cloud-run = callPackage ../development/python-modules/google-cloud-run { };
+
   google-cloud-runtimeconfig =
     callPackage ../development/python-modules/google-cloud-runtimeconfig
       { };
