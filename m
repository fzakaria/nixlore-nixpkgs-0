From: "Xaver Wenhart" <git@xavwe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oxipng-pybind: init at 10.1.1.post3
Date: Thu, 23 Jul 2026 14:31:31 +0000
Message-ID: <544881.patch.a965929a21f6@nixpkgs.nixlore.dev>
In-Reply-To: <544881@nixpkgs.nixlore.dev>
References: <544881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544881/commits/a965929a21f6e9e6c669c5182c24cff831de000e
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oxipng-pybind/default.nix  | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/oxipng-pybind/default.nix

diff --git a/pkgs/development/python-modules/oxipng-pybind/default.nix b/pkgs/development/python-modules/oxipng-pybind/default.nix
new file mode 100644
index 000000000000..781a8808074c
--- /dev/null
+++ b/pkgs/development/python-modules/oxipng-pybind/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pillow,
+  tomlkit,
+  pyyaml,
+  rustPlatform,
+}:
+
+buildPythonPackage rec {
+  pname = "oxipng-pybind";
+  version = "10.1.1.post3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pdomain";
+    repo = "oxipng-pybind";
+    rev = "v${version}";
+    hash = "sha256-6ET4bfe5hk+SS4LtvK1WfCj9Zccp/zse5la5osituAo=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-DiM0Iwx2BJJSvOayw9FZ1ZmFX2H0TFBeaD+dxTqIqPE=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeCheckInputs = [
+    rustPlatform.cargoCheckHook
+    pytestCheckHook
+    pillow
+    tomlkit
+    pyyaml
+  ];
+
+  pythonImportsCheck = [
+    "oxipng"
+  ];
+
+  meta = {
+    description = "Focused Python bindings for oxipng";
+    homepage = "https://github.com/pdomain/oxipng-pybind";
+    changelog = "https://github.com/pdomain/oxipng-pybind/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ xavwe ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59611c41a313..e2ac3bfbe9db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12674,6 +12674,8 @@ self: super: with self; {
 
   owslib = callPackage ../development/python-modules/owslib { };
 
+  oxipng-pybind = callPackage ../development/python-modules/oxipng-pybind { };
+
   oyaml = callPackage ../development/python-modules/oyaml { };
 
   p1monitor = callPackage ../development/python-modules/p1monitor { };
