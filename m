From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.intesis-gw-modbus: init at 0.3.1
Date: Thu, 26 Nov 2026 19:35:35 +0000
Message-ID: <593783.patch.59d0cf81556f@nixpkgs.nixlore.dev>
In-Reply-To: <593783@nixpkgs.nixlore.dev>
References: <593783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593783/commits/59d0cf81556fd96aa0dbfd2f9773df5cf2f83fd3
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intesis-gw-modbus/default.nix             | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/intesis-gw-modbus/default.nix

diff --git a/pkgs/development/python-modules/intesis-gw-modbus/default.nix b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
new file mode 100644
index 000000000000..818bb0491291
--- /dev/null
+++ b/pkgs/development/python-modules/intesis-gw-modbus/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  modbus-connection,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "intesis-gw-modbus";
+  version = "0.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "TimoPtr";
+    repo = "intesis-gw-modbus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VtxH3YezAUjFdxrrpRlgCnVATeZDb37xg7b228jhC/c=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=84.2.1" "setuptools" \
+      --replace-fail "setuptools-scm>=10.3.4" "setuptools-scm"
+  '';
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ modbus-connection ] ++ modbus-connection.optional-dependencies.tmodbus;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "intesis_gw_modbus" ];
+
+  meta = {
+    description = "Python library for Intesis INMBS Modbus gateways";
+    homepage = "https://github.com/TimoPtr/intesis-gw-modbus";
+    changelog = "https://github.com/TimoPtr/intesis-gw-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..0c59b72a3a5a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8608,6 +8608,8 @@ self: super: with self; {
 
   intervaltree = callPackage ../development/python-modules/intervaltree { };
 
+  intesis-gw-modbus = callPackage ../development/python-modules/intesis-gw-modbus { };
+
   into-dbus-python = callPackage ../development/python-modules/into-dbus-python { };
 
   inventree = callPackage ../development/python-modules/inventree { };
