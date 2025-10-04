From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.zundler: init at 0.3.0
Date: Sat, 04 Oct 2025 23:55:58 +0000
Message-ID: <448686.patch.de8ec6019ba9@nixpkgs.nixlore.dev>
In-Reply-To: <448686@nixpkgs.nixlore.dev>
References: <448686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448686/commits/de8ec6019ba9059f94a13536b19829efd32519d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bundle assets of distributed HTML docs into one self-contained
HTML file

https://github.com/AdrianVollmer/Zundler
---
 .../python-modules/zundler/default.nix        | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/zundler/default.nix

diff --git a/pkgs/development/python-modules/zundler/default.nix b/pkgs/development/python-modules/zundler/default.nix
new file mode 100644
index 000000000000..2a1ac8f8195f
--- /dev/null
+++ b/pkgs/development/python-modules/zundler/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  lxml,
+  nox,
+  pytest-docker,
+  pytest-selenium,
+  pytestCheckHook,
+  python-magic,
+  selenium,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "zundler";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AdrianVollmer";
+    repo = "Zundler";
+    tag = version;
+    hash = "sha256-RUzVeJLRB9y6lS0tCkseoFgND1MXT7s2o7vNuUpdRDE=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    lxml
+    python-magic
+    sphinx
+  ];
+
+  nativeCheckInputs = [
+    nox
+    pytestCheckHook
+    pytest-docker
+    pytest-selenium
+    selenium
+  ];
+
+  # Tests are container-based
+  doCheck = false;
+
+  pythonImportsCheck = [ "zundler" ];
+
+  meta = {
+    description = "Bundle assets of distributed HTML docs into one self-contained HTML file";
+    homepage = "https://github.com/AdrianVollmer/Zundler";
+    changelog = "https://github.com/AdrianVollmer/Zundler/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 560ecc8aa937..91b707f653e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20617,6 +20617,8 @@ self: super: with self; {
 
   zulip-emoji-mapping = callPackage ../development/python-modules/zulip-emoji-mapping { };
 
+  zundler = callPackage ../development/python-modules/zundler { };
+
   zwave-js-server-python = callPackage ../development/python-modules/zwave-js-server-python { };
 
   zwave-me-ws = callPackage ../development/python-modules/zwave-me-ws { };
