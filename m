From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-privilegedaccessmanager: init at 0.4.1
Date: Mon, 03 Aug 2026 09:17:29 +0000
Message-ID: <548735.patch.ca1f413aaf97@nixpkgs.nixlore.dev>
In-Reply-To: <548735@nixpkgs.nixlore.dev>
References: <548735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548735/commits/ca1f413aaf9791607b3f11ee71f7657aa8adccea
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-privilegedaccessmanager/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-privilegedaccessmanager/default.nix b/pkgs/development/python-modules/google-cloud-privilegedaccessmanager/default.nix
new file mode 100644
index 000000000000..26a7ff14bc7e
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-privilegedaccessmanager/default.nix
@@ -0,0 +1,59 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  setuptools,
+
+  # dependencies
+  google-api-core,
+  google-auth,
+  grpcio,
+  proto-plus,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-privilegedaccessmanager";
+  version = "0.4.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-cloud-privilegedaccessmanager-v${version}";
+    hash = "sha256-ywRS1BfK6s+gcU8QRem0cSnfZq4BUQ2ABNcgnOa01LI=";
+  };
+
+  sourceRoot = "${src.name}/packages/google-cloud-privilegedaccessmanager";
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
+  pythonImportsCheck = [
+    "google.cloud.privilegedaccessmanager"
+    "google.cloud.privilegedaccessmanager_v1"
+  ];
+
+  meta = {
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-cloud-privilegedaccessmanager/CHANGELOG.md";
+    description = "Google Cloud Privilegedaccessmanager API client library";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/${src.tag}/packages/google-cloud-privilegedaccessmanager";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9aff07bb77d4..68a09302db36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6932,6 +6932,10 @@ self: super: with self; {
 
   google-cloud-os-config = callPackage ../development/python-modules/google-cloud-os-config { };
 
+  google-cloud-privilegedaccessmanager =
+    callPackage ../development/python-modules/google-cloud-privilegedaccessmanager
+      { };
+
   google-cloud-pubsub = callPackage ../development/python-modules/google-cloud-pubsub { };
 
   google-cloud-redis = callPackage ../development/python-modules/google-cloud-redis { };
