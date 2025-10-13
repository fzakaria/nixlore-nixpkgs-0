From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] python3Packages.inquirer3: init at 0.6.1
Date: Mon, 13 Oct 2025 03:47:43 +0000
Message-ID: <451546.patch.d857e97037cc@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/d857e97037cc57bb8a78a6d7f41277bb05d68208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inquirer3/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/inquirer3/default.nix

diff --git a/pkgs/development/python-modules/inquirer3/default.nix b/pkgs/development/python-modules/inquirer3/default.nix
new file mode 100644
index 000000000000..949c7513141c
--- /dev/null
+++ b/pkgs/development/python-modules/inquirer3/default.nix
@@ -0,0 +1,47 @@
+{
+  blessed,
+  buildPythonPackage,
+  editor,
+  fetchFromGitHub,
+  lib,
+  pexpect,
+  poetry-core,
+  pytestCheckHook,
+  readchar,
+}:
+
+buildPythonPackage rec {
+  pname = "inquirer3";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "guysalt";
+    repo = "python-inquirer3";
+    tag = "v${version}";
+    hash = "sha256-IReJlwVgjTlTlD0xTVWrzQ0ITvCQvPJ86zCmffaoPk4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    blessed
+    editor
+    readchar
+  ];
+
+  pythonImportsCheck = [ "inquirer3" ];
+
+  nativeCheckInputs = [
+    pexpect
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/guysalt/python-inquirer3/releases/tag/${src.tag}";
+    description = "Collection of common interactive command line user interfaces, based on Inquirer.js";
+    homepage = "https://github.com/guysalt/python-inquirer3";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 180e30bd3a19..71c3607f35f4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7151,6 +7151,8 @@ self: super: with self; {
 
   inquirer = callPackage ../development/python-modules/inquirer { };
 
+  inquirer3 = callPackage ../development/python-modules/inquirer3 { };
+
   inquirerpy = callPackage ../development/python-modules/inquirerpy { };
 
   inscriptis = callPackage ../development/python-modules/inscriptis { };
