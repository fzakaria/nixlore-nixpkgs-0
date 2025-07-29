From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydle: init at 1.1.0
Date: Tue, 29 Jul 2025 12:36:23 +0000
Message-ID: <429343.patch.e964eef816de@nixpkgs.nixlore.dev>
In-Reply-To: <429343@nixpkgs.nixlore.dev>
References: <429343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429343/commits/e964eef816de44586cd96d992cb5be865d710e9e
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydle/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydle/default.nix

diff --git a/pkgs/development/python-modules/pydle/default.nix b/pkgs/development/python-modules/pydle/default.nix
new file mode 100644
index 000000000000..50597296374f
--- /dev/null
+++ b/pkgs/development/python-modules/pydle/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  fetchFromGitea,
+  lib,
+  nix-update-script,
+  poetry-core,
+  pytestCheckHook,
+  pure-sasl,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "pydle";
+  version = "1.1.0";
+  pyproject = true;
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "shiz";
+    repo = "pydle";
+    tag = "v${version}";
+    hash = "sha256-LxlE0JVKgwDcPB7QuKkmfBWG33pDzG0F9qaL88xF8r4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pure-sasl
+  ];
+
+  pythonImportsCheck = [
+    "pydle"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IRCv3-compliant Python 3 IRC library";
+    homepage = "https://codeberg.org/shiz/pydle";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ polyfloyd ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb1701b3f7d8..4a6d71ded672 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12775,6 +12775,8 @@ self: super: with self; {
 
   pydispatcher = callPackage ../development/python-modules/pydispatcher { };
 
+  pydle = callPackage ../development/python-modules/pydle { };
+
   pydmd = callPackage ../development/python-modules/pydmd { };
 
   pydocstyle = callPackage ../development/python-modules/pydocstyle { };
