From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.pystrum: init at 0.4-unstable-2025-01-16
Date: Tue, 09 Dec 2025 17:11:10 +0000
Message-ID: <469354.patch.aa973682e866@nixpkgs.nixlore.dev>
In-Reply-To: <469354@nixpkgs.nixlore.dev>
References: <469354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469354/commits/aa973682e866064a193d20d3989563dfec3873d4
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pystrum/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pystrum/default.nix

diff --git a/pkgs/development/python-modules/pystrum/default.nix b/pkgs/development/python-modules/pystrum/default.nix
new file mode 100644
index 000000000000..d98a9f4557e0
--- /dev/null
+++ b/pkgs/development/python-modules/pystrum/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  matplotlib,
+  numpy,
+  scipy,
+  six,
+}:
+
+buildPythonPackage {
+  pname = "pystrum";
+  version = "0.4-unstable-2025-01-16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adalca";
+    repo = "pystrum";
+    rev = "d83bd99ce25e3c79789f6891c174c39ec7f5209b";
+    hash = "sha256-wzdfxQVSr4A2saSW25wjXzs99I3lTxbxboqrj9A/jJQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    matplotlib
+    scipy
+    six
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  doCheck = false; # no tests in repo
+
+  pythonImportsCheck = [ "pystrum" ];
+
+  meta = {
+    description = "Imaging focused utility library";
+    homepage = "https://github.com/adalca/pystrum";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7b1dbe7b84e..c10b4e255961 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14654,6 +14654,8 @@ self: super: with self; {
 
   pystray = callPackage ../development/python-modules/pystray { };
 
+  pystrum = callPackage ../development/python-modules/pystrum { };
+
   pysubs2 = callPackage ../development/python-modules/pysubs2 { };
 
   pysuezv2 = callPackage ../development/python-modules/pysuezv2 { };
