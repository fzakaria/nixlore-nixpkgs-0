From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-vectorsearch: init at 0.11.2
Date: Tue, 29 Sep 2026 10:27:45 +0000
Message-ID: <568210.patch.7a4895f043b1@nixpkgs.nixlore.dev>
In-Reply-To: <568210@nixpkgs.nixlore.dev>
References: <568210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568210/commits/7a4895f043b163e1310889045e4185d196c239ae
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-vectorsearch/default.nix     | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-vectorsearch/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-vectorsearch/default.nix b/pkgs/development/python-modules/google-cloud-vectorsearch/default.nix
new file mode 100644
index 000000000000..1232ab14748d
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-vectorsearch/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  google-api-core,
+  google-auth,
+  grpcio,
+  proto-plus,
+  protobuf,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "google-cloud-vectorsearch";
+  version = "0.11.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "google_cloud_vectorsearch";
+    inherit (finalAttrs) version;
+    hash = "sha256-cHkmOucCEio/2GX6q6thoQM5eGhDx1UG7o6flZMxYkQ=";
+  };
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
+  preCheck = ''
+    # don't import the source directory for testing
+    rm -r google
+  '';
+
+  pythonImportsCheck = [
+    "google.cloud.vectorsearch_v1"
+    "google.cloud.vectorsearch_v1beta"
+  ];
+
+  meta = {
+    description = "Google Cloud Vectorsearch API client library";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-vectorsearch";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaravrav ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..cdb43e9ad5d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7084,6 +7084,8 @@ self: super: with self; {
 
   google-cloud-translate = callPackage ../development/python-modules/google-cloud-translate { };
 
+  google-cloud-vectorsearch = callPackage ../development/python-modules/google-cloud-vectorsearch { };
+
   google-cloud-videointelligence =
     callPackage ../development/python-modules/google-cloud-videointelligence
       { };
