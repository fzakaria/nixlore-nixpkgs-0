From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.py-key-value-shared-test: init at 0.3.0
Date: Mon, 12 Jan 2026 16:20:58 +0000
Message-ID: <479412.patch.d1d35a6def2c@nixpkgs.nixlore.dev>
In-Reply-To: <479412@nixpkgs.nixlore.dev>
References: <479412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479412/commits/d1d35a6def2c8e63b28c8be137a60343d05366a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-key-value-shared-test/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-key-value-shared-test/default.nix

diff --git a/pkgs/development/python-modules/py-key-value-shared-test/default.nix b/pkgs/development/python-modules/py-key-value-shared-test/default.nix
new file mode 100644
index 000000000000..be9c862e87c3
--- /dev/null
+++ b/pkgs/development/python-modules/py-key-value-shared-test/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-key-value-shared-test";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "strawgate";
+    repo = "py-key-value";
+    tag = finalAttrs.version;
+    hash = "sha256-4ji+GzJTv1QnC5n/OaL9vR65j8BQmJsVGGnjjuulDiU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/key-value/key-value-shared-test";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "uv_build>=0.8.2,<0.9.0" \
+        "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  pythonImportsCheck = [ "key_value.shared_test" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Utils for key-value-shared";
+    homepage = "https://github.com/strawgate/py-key-value/tree/main/key-value/key-value-shared-test";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cb29e0e88c8..4787bedc0e6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12812,6 +12812,8 @@ self: super: with self; {
 
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
 
+  py-key-value-shared-test = callPackage ../development/python-modules/py-key-value-shared-test { };
+
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
 
   py-libzfs = callPackage ../development/python-modules/py-libzfs { };
