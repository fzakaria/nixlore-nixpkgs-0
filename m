From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.pytablereader: init at 0.31.4
Date: Fri, 17 Jul 2026 10:48:37 +0000
Message-ID: <542909.patch.92997ccaa401@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/92997ccaa401a0029987e86ab508fcbe5bde16f6
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 .../python-modules/pytablereader/default.nix  | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytablereader/default.nix

diff --git a/pkgs/development/python-modules/pytablereader/default.nix b/pkgs/development/python-modules/pytablereader/default.nix
new file mode 100644
index 000000000000..7cc49ec3f4cf
--- /dev/null
+++ b/pkgs/development/python-modules/pytablereader/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  beautifulsoup4,
+  dataproperty,
+  excelrd,
+  jsonschema,
+  markdown,
+  mbstrdecoder,
+  path,
+  pathvalidate,
+  retryrequests,
+  simplesqlite,
+  tabledata,
+  typepy,
+}:
+
+buildPythonPackage rec {
+  pname = "pytablereader";
+  version = "0.31.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "pytablereader";
+    tag = "v${version}";
+    hash = "sha256-SxYP6JT7r9udUFh6ZADvKmMMnvFcStFx8qelK8pmsZ0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "path"
+    "typepy"
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    dataproperty
+    jsonschema
+    mbstrdecoder
+    path
+    pathvalidate
+    tabledata
+    typepy
+  ];
+
+  optional-dependencies = {
+    excel = [ excelrd ];
+    md = [ markdown ];
+    sqlite = [ simplesqlite ];
+    url = [ retryrequests ];
+  };
+
+  pythonImportsCheck = [ "pytablereader" ];
+
+  meta = {
+    description = "Python library to load tabular data from various data formats";
+    homepage = "https://github.com/thombashi/pytablereader";
+    changelog = "https://github.com/thombashi/pytablereader/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61c0d4a6e281..8c13dcfe5d6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16809,6 +16809,8 @@ self: super: with self; {
 
   pytabix = callPackage ../development/python-modules/pytabix { };
 
+  pytablereader = callPackage ../development/python-modules/pytablereader { };
+
   pytablewriter = callPackage ../development/python-modules/pytablewriter { };
 
   pytaglib = callPackage ../development/python-modules/pytaglib { };
