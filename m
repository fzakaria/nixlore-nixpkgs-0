From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.freeze-core: init at 0.4.1
Date: Tue, 11 Nov 2025 04:20:36 +0000
Message-ID: <460563.patch.02560c05ae1b@nixpkgs.nixlore.dev>
In-Reply-To: <460563@nixpkgs.nixlore.dev>
References: <460563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460563/commits/02560c05ae1b5477e2305b7716b87e50e3bd8a91
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/freeze-core/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/freeze-core/default.nix

diff --git a/pkgs/development/python-modules/freeze-core/default.nix b/pkgs/development/python-modules/freeze-core/default.nix
new file mode 100644
index 000000000000..8ab78119b42c
--- /dev/null
+++ b/pkgs/development/python-modules/freeze-core/default.nix
@@ -0,0 +1,50 @@
+{
+  buildPythonPackage,
+  distutils,
+  fetchFromGitHub,
+  filelock,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "freeze-core";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "marcelotduarte";
+    repo = "freeze-core";
+    tag = version;
+    hash = "sha256-9uw47EwMl/I6/A76w0xrfexv9D0uKskow8zUmcdnnfE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=78.1.1,<=80.9.0" "setuptools>=78.1.1"
+  '';
+
+  build-system = [
+    distutils
+    setuptools
+  ];
+
+  dependencies = [
+    filelock
+  ];
+
+  pythonImportsCheck = [ "freeze_core" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/marcelotduarte/freeze-core/releases/tag/${src.tag}";
+    description = "Core dependency for cx_Freeze";
+    homepage = "https://github.com/marcelotduarte/freeze-core";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d556f008d00..2253d01e984d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5689,6 +5689,8 @@ self: super: with self; {
 
   freetype-py = callPackage ../development/python-modules/freetype-py { };
 
+  freeze-core = callPackage ../development/python-modules/freeze-core { };
+
   freezegun = callPackage ../development/python-modules/freezegun { };
 
   frelatage = callPackage ../development/python-modules/frelatage { };
