From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fava-investor: init at 1.0.1
Date: Fri, 14 Nov 2025 22:52:26 +0000
Message-ID: <461746.patch.b7fed2886267@nixpkgs.nixlore.dev>
In-Reply-To: <461746@nixpkgs.nixlore.dev>
References: <461746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461746/commits/b7fed2886267af522d16ead1bdd7256a33821ca6
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fava-investor/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/fava-investor/default.nix

diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
new file mode 100644
index 000000000000..b48017855e4f
--- /dev/null
+++ b/pkgs/development/python-modules/fava-investor/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+  beancount,
+  click,
+  click-aliases,
+  fava,
+  packaging,
+  pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  setuptools-scm,
+  tabulate,
+  yfinance,
+}:
+buildPythonPackage rec {
+  pname = "fava-investor";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "redstreet";
+    repo = "fava_investor";
+    tag = version;
+    hash = "sha256-WuXbZcia0n9SoiCSB2SkMUjBHsMOA0gCIf9ZEU9pTPA=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    beancount
+    click
+    click-aliases
+    fava
+    packaging
+    python-dateutil
+    tabulate
+    yfinance
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "fava_investor" ];
+
+  meta = {
+    description = "Comprehensive set of reports, analyses, and tools for investments, for Beancount and Fava";
+    homepage = "https://github.com/redstreet/fava_investor";
+    changelog = "https://github.com/redstreet/fava_investor/blob/main/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a06ae263ac5..3eddfddd8026 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5220,6 +5220,8 @@ self: super: with self; {
 
   fava-dashboards = callPackage ../development/python-modules/fava-dashboards { };
 
+  fava-investor = callPackage ../development/python-modules/fava-investor { };
+
   favicon = callPackage ../development/python-modules/favicon { };
 
   fe25519 = callPackage ../development/python-modules/fe25519 { };
