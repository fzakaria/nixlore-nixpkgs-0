From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] meraki-cli: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:08 +0000
Message-ID: <483842.patch.37abaa702d17@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/37abaa702d172feb88612ce44d5577b55d3979c6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/me/meraki-cli/package.nix  | 54 ++++++++++++++++++++++
 pkgs/tools/admin/meraki-cli/default.nix | 61 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 54 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/me/meraki-cli/package.nix
 delete mode 100644 pkgs/tools/admin/meraki-cli/default.nix

diff --git a/pkgs/by-name/me/meraki-cli/package.nix b/pkgs/by-name/me/meraki-cli/package.nix
new file mode 100644
index 000000000000..1080ecfe0ae6
--- /dev/null
+++ b/pkgs/by-name/me/meraki-cli/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "meraki-cli";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "meraki_cli";
+    inherit version;
+    hash = "sha256-FHcKgppclc0L6yuCkpVYfr+jq8hNkt7Hq/44mpHMR20=";
+  };
+
+  disabledTests = [
+    # requires files not in PyPI tarball
+    "TestDocVersions"
+    "TestHelps"
+    # requires running "pip install"
+    "TestUpgrade"
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    jinja2
+    meraki
+    rich
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [
+    "meraki_cli"
+  ];
+
+  meta = {
+    homepage = "https://github.com/PackeTsar/meraki-cli";
+    description = "Simple CLI tool to automate and control your Cisco Meraki Dashboard";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dylanmtaylor ];
+    platforms = lib.platforms.unix;
+    mainProgram = "meraki";
+  };
+}
diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
deleted file mode 100644
index 066c5cedffa2..000000000000
--- a/pkgs/tools/admin/meraki-cli/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  argcomplete,
-  jinja2,
-  meraki,
-  rich,
-  fetchPypi,
-  buildPythonApplication,
-  pytestCheckHook,
-  requests-mock,
-  setuptools,
-}:
-
-buildPythonApplication rec {
-  pname = "meraki-cli";
-  version = "1.5.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "meraki_cli";
-    inherit version;
-    hash = "sha256-FHcKgppclc0L6yuCkpVYfr+jq8hNkt7Hq/44mpHMR20=";
-  };
-
-  disabledTests = [
-    # requires files not in PyPI tarball
-    "TestDocVersions"
-    "TestHelps"
-    # requires running "pip install"
-    "TestUpgrade"
-  ];
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    argcomplete
-    jinja2
-    meraki
-    rich
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    requests-mock
-  ];
-
-  pythonImportsCheck = [
-    "meraki_cli"
-  ];
-
-  meta = {
-    homepage = "https://github.com/PackeTsar/meraki-cli";
-    description = "Simple CLI tool to automate and control your Cisco Meraki Dashboard";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dylanmtaylor ];
-    platforms = lib.platforms.unix;
-    mainProgram = "meraki";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6630a68cebcc..da1bad575748 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6062,8 +6062,6 @@ with pkgs;
 
   mavproxy = python3Packages.callPackage ../applications/science/robotics/mavproxy { };
 
-  meraki-cli = python3Packages.callPackage ../tools/admin/meraki-cli { };
-
   python-matter-server =
     with python3Packages;
     toPythonApplication (
