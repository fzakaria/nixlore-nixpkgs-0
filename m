From: "Angelo" <angelo@frangione.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ovirt-engine-sdk: init at 4.6.3
Date: Mon, 20 Apr 2026 13:03:50 +0000
Message-ID: <511731.patch.e31173c9e13f@nixpkgs.nixlore.dev>
In-Reply-To: <511731@nixpkgs.nixlore.dev>
References: <511731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511731/commits/e31173c9e13fd7403e6dc29c24ce6ef965a16e8c
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ovirt-engine-sdk/default.nix              | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovirt-engine-sdk/default.nix

diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
new file mode 100644
index 000000000000..54bda85a61d5
--- /dev/null
+++ b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  libxml2,
+  pycurl,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ovirt-engine-sdk";
+  version = "4.6.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ovirt_engine_sdk_python";
+    inherit version;
+    hash = "sha256-nPAkJ5K4kQy3st7MOIbbLM/XeVB+Rqwc4qUlcwdf098=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ libxml2 ];
+
+  dependencies = [ pycurl ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "/usr/include/libxml2" "${libxml2.dev}/include/libxml2" \
+      --replace-fail "libraries=[" "library_dirs=['${libxml2.out}/lib'], libraries=["
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [
+    # examples/test_connection.py requires a real oVirt engine
+    "--ignore=examples"
+    # these tests fail at collection due to a missing TestServer mock
+    "--ignore=tests/test_cluster_service.py"
+    "--ignore=tests/test_connection_create.py"
+    "--ignore=tests/test_connection_error.py"
+    "--ignore=tests/test_datacenter_service.py"
+    "--ignore=tests/test_invalid_authentication.py"
+    "--ignore=tests/test_iscsi_discover.py"
+    "--ignore=tests/test_setupnetworks.py"
+    "--ignore=tests/test_storage_domain_service.py"
+    "--ignore=tests/test_vm_service.py"
+  ];
+
+  pythonImportsCheck = [ "ovirtsdk4" ];
+
+  meta = {
+    description = "The oVirt Python SDK is a Python package that simplifies access to the oVirt Engine API";
+    downloadPage = "https://pypi.org/project/ovirt-engine-sdk-python/";
+    homepage = "https://github.com/oVirt/ovirt-engine-sdk";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sulfiore ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 067fbf6bdaad..978f4c665795 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12001,6 +12001,8 @@ self: super: with self; {
 
   ovh = callPackage ../development/python-modules/ovh { };
 
+  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk { };
+
   ovmfvartool = callPackage ../development/python-modules/ovmfvartool { };
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
