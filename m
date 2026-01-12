From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.py-key-value-shared: init at 0.3.0
Date: Mon, 12 Jan 2026 16:20:59 +0000
Message-ID: <479412.patch.03668589390f@nixpkgs.nixlore.dev>
In-Reply-To: <479412@nixpkgs.nixlore.dev>
References: <479412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479412/commits/03668589390fd4b1fae193116146e1ddff2b8eef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-key-value-shared/default.nix           | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-key-value-shared/default.nix

diff --git a/pkgs/development/python-modules/py-key-value-shared/default.nix b/pkgs/development/python-modules/py-key-value-shared/default.nix
new file mode 100644
index 000000000000..0b348b0d31cf
--- /dev/null
+++ b/pkgs/development/python-modules/py-key-value-shared/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  beartype,
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
+  pytest-xdist,
+  inline-snapshot,
+  py-key-value-shared-test,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "py-key-value-shared";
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
+  sourceRoot = "${finalAttrs.src.name}/key-value/key-value-shared";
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
+  dependencies = [
+    beartype
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "key_value.shared" ];
+
+  nativeCheckInputs = [
+    inline-snapshot
+    py-key-value-shared-test
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Shared code between key-value-aio and key-value-sync";
+    homepage = "https://github.com/strawgate/py-key-value/tree/main/key-value/key-value-shared";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4787bedc0e6e..8a41751e47b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12812,6 +12812,8 @@ self: super: with self; {
 
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
 
+  py-key-value-shared = callPackage ../development/python-modules/py-key-value-shared { };
+
   py-key-value-shared-test = callPackage ../development/python-modules/py-key-value-shared-test { };
 
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
