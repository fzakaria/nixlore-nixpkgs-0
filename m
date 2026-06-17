From: "TheCodedKid" <samuel.raumin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.atopile-kicad-python: init at 0.5.1
Date: Wed, 17 Jun 2026 22:51:53 +0000
Message-ID: <532805.patch.e1d50d38a853@nixpkgs.nixlore.dev>
In-Reply-To: <532805@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805/commits/e1d50d38a853a2c3eaec6962193fd4aadd58c938
X-GitHub-Login: TheCodedKid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../atopile-kicad-python/default.nix          | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/development/python-modules/atopile-kicad-python/default.nix

diff --git a/pkgs/development/python-modules/atopile-kicad-python/default.nix b/pkgs/development/python-modules/atopile-kicad-python/default.nix
new file mode 100644
index 000000000000..d074d6850d31
--- /dev/null
+++ b/pkgs/development/python-modules/atopile-kicad-python/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pkgs,
+
+  # build-system
+  mypy-protobuf_3_6,
+  poetry-core,
+  protoletariat,
+
+  # dependencies
+  protobuf,
+  pynng,
+  pythonOlder,
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "atopile-kicad-python";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "atopile";
+    repo = "kicad-python";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Qs0xnq+dcgm6U4i2vvyC05Am76/njwgk8P7zeXoawqg=";
+  };
+
+  # The repo declares itself as "kicad-python" 0.6.0.dev0; atopile only renames
+  # it to atopile-kicad-python at PyPI publish time. Match that for dependents.
+  # Disabling the build script fixes: FileExistsError: File already exists .../kipy/__init__.py
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'name = "kicad-python"' \
+        'name = "atopile-kicad-python"' \
+      --replace-fail \
+        'version = "0.6.0.dev0"' \
+        'version = "${finalAttrs.version}"' \
+      --replace-fail \
+        'script =' \
+        "#"
+  '';
+
+  build-system = [
+    poetry-core
+    protoletariat
+  ];
+
+  nativeBuildInputs = [
+    mypy-protobuf_3_6
+    pkgs.protobuf
+  ];
+
+  # Generate the protobuf bindings
+  preBuild = ''
+    python build.py
+  '';
+
+  pythonRelaxDeps = [ "protobuf" ];
+  dependencies = [
+    protobuf
+    pynng
+  ]
+  ++ lib.optionals (pythonOlder "3.13") [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "kipy" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "KiCad API Python Bindings (atopile fork)";
+    homepage = "https://github.com/atopile/kicad-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thecodedkid ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96cab5ede9fd..32a107046d60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1571,6 +1571,8 @@ self: super: with self; {
 
   atopile-easyeda2kicad = callPackage ../development/python-modules/atopile-easyeda2kicad { };
 
+  atopile-kicad-python = callPackage ../development/python-modules/atopile-kicad-python { };
+
   atproto = callPackage ../development/python-modules/atproto { };
 
   atpublic = callPackage ../development/python-modules/atpublic { };
