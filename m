From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.py-key-value-shared: init at 0.3.0
Date: Wed, 07 Jan 2026 10:04:58 +0000
Message-ID: <477688.patch.22c94c8f8fb1@nixpkgs.nixlore.dev>
In-Reply-To: <477688@nixpkgs.nixlore.dev>
References: <477688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477688/commits/22c94c8f8fb159c75891ec7c5c08c75603b03229
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../py-key-value-shared/default.nix           | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-key-value-shared/default.nix

diff --git a/pkgs/development/python-modules/py-key-value-shared/default.nix b/pkgs/development/python-modules/py-key-value-shared/default.nix
new file mode 100644
index 000000000000..a389246b5e02
--- /dev/null
+++ b/pkgs/development/python-modules/py-key-value-shared/default.nix
@@ -0,0 +1,58 @@
+{
+  beartype,
+  buildPythonPackage,
+  fetchFromGitHub,
+  inline-snapshot,
+  lib,
+  pytestCheckHook,
+  pytest-xdist,
+  typing-extensions,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "py-key-value-shared";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "strawgate";
+    repo = "py-key-value";
+    tag = version;
+    hash = "sha256-4ji+GzJTv1QnC5n/OaL9vR65j8BQmJsVGGnjjuulDiU=";
+  };
+
+  sourceRoot = "${src.name}/key-value/key-value-shared";
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    beartype
+    typing-extensions
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.8.2,<0.9.0" "uv_build"
+  '';
+
+  nativeCheckInputs = [
+    inline-snapshot
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  disabledTestPaths = [
+    # Missing key_value.sharedtest module
+    "tests/utils/test_managed_entry.py"
+  ];
+
+  pythonImportsCheck = [ "key_value.shared" ];
+
+  meta = {
+    description = "Shared module for py-key-value packages";
+    homepage = "https://strawgate.com/py-key-value/";
+    changelog = "https://github.com/strawgate/py-key-value/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0854d9f1692..05522cd59d78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12802,6 +12802,8 @@ self: super: with self; {
 
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
 
+  py-key-value-shared = callPackage ../development/python-modules/py-key-value-shared { };
+
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
 
   py-libzfs = callPackage ../development/python-modules/py-libzfs { };
