From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ds-server-lib: init at 6.0.0b3
Date: Tue, 25 Nov 2025 08:34:29 +0000
Message-ID: <464841.patch.269c68aa2006@nixpkgs.nixlore.dev>
In-Reply-To: <464841@nixpkgs.nixlore.dev>
References: <464841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464841/commits/269c68aa2006755fb44d51cb39872d85c84b5026
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ds-server-lib/default.nix  | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/ds-server-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-server-lib/default.nix b/pkgs/development/python-modules/ds-server-lib/default.nix
new file mode 100644
index 000000000000..04cf758c3630
--- /dev/null
+++ b/pkgs/development/python-modules/ds-server-lib/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  dep-scan,
+
+  # build
+  setuptools,
+
+  # deps
+  appthreat-vulnerability-db,
+  custom-json-diff,
+  ds-analysis-lib,
+  quart,
+  rich,
+
+  # test
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "ds-server-lib";
+  inherit (dep-scan) version src;
+  pyproject = true;
+
+  sourceRoot = "${src.name}/packages/server-lib";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    appthreat-vulnerability-db
+    custom-json-diff
+    ds-analysis-lib
+    quart
+    rich
+  ];
+
+  pythonImportsCheck = [ "server_lib" ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-asyncio
+  ];
+
+  meta = {
+    description = "Server library for owasp depscan";
+    inherit (dep-scan.meta)
+      homepage
+      license
+      maintainers
+      teams
+      ;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52102aced862..e5a68cc9e3ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4542,6 +4542,8 @@ self: super: with self; {
 
   ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
 
+  ds-server-lib = callPackage ../development/python-modules/ds-server-lib { };
+
   ds-store = callPackage ../development/python-modules/ds-store { };
 
   ds-xbom-lib = callPackage ../development/python-modules/ds-xbom-lib { };
