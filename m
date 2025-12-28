From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.typer-config: init at 1.4.3
Date: Sun, 28 Dec 2025 21:12:21 +0000
Message-ID: <474884.patch.b9ba10635855@nixpkgs.nixlore.dev>
In-Reply-To: <474884@nixpkgs.nixlore.dev>
References: <474884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474884/commits/b9ba106358551d02b643c9df959b2a1273b860c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Utilities for working with configuration files in typer CLIs

https://github.com/maxb2/typer-config
---
 .../python-modules/typer-config/default.nix   | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/typer-config/default.nix

diff --git a/pkgs/development/python-modules/typer-config/default.nix b/pkgs/development/python-modules/typer-config/default.nix
new file mode 100644
index 000000000000..b3447e2bfc9d
--- /dev/null
+++ b/pkgs/development/python-modules/typer-config/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pydantic,
+  pytestCheckHook,
+  python-dotenv,
+  pyyaml,
+  schema,
+  toml,
+  typer,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "typer-config";
+  version = "1.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maxb2";
+    repo = "typer-config";
+    tag = version;
+    hash = "sha256-pR32E6zdlfNpzIS4u/WOCxuqrnjDWZYiroUu92RBHVM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.7.19,<0.8.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ typer ];
+
+  optional-dependencies = {
+    all = [
+      python-dotenv
+      pyyaml
+      toml
+    ];
+    python-dotenv = [ python-dotenv ];
+    toml = [ toml ];
+    yaml = [ pyyaml ];
+  };
+
+  nativeCheckInputs = [
+    pydantic
+    pytestCheckHook
+    schema
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "typer_config" ];
+
+  disabledTestPaths = [
+    # Don't test the example
+    "tests/test_example.py"
+  ];
+
+  meta = {
+    description = "Utilities for working with configuration files in typer CLIs";
+    homepage = "https://github.com/maxb2/typer-config";
+    changelog = "https://github.com/maxb2/typer-config/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e45622952ab8..7da0fbdc1ac3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19365,6 +19365,8 @@ self: super: with self; {
 
   typer = callPackage ../development/python-modules/typer { };
 
+  typer-config = callPackage ../development/python-modules/typer-config { };
+
   typer-shell = callPackage ../development/python-modules/typer-shell { };
 
   typer-slim = self.typer.override { package = "typer-slim"; };
