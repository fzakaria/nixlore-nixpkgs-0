From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dt8852: init at 1.1.0
Date: Sun, 11 Jan 2026 16:37:58 +0000
Message-ID: <479083.patch.eff442e7c7a9@nixpkgs.nixlore.dev>
In-Reply-To: <479083@nixpkgs.nixlore.dev>
References: <479083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479083/commits/eff442e7c7a9923c092c9fe4f643b44fb22f925b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dt8852/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/dt8852/default.nix

diff --git a/pkgs/development/python-modules/dt8852/default.nix b/pkgs/development/python-modules/dt8852/default.nix
new file mode 100644
index 000000000000..521898d00a96
--- /dev/null
+++ b/pkgs/development/python-modules/dt8852/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+  pyserial,
+}:
+
+buildPythonPackage rec {
+  pname = "dt8852";
+  version = "1.1.0";
+  pyproject = true;
+
+  # Not using Codeberg because there's no tagged release there.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3WiHJQnlP39CGzxu/sZ1jWcP40tyr2G62H4yYuwS0wA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyserial
+  ];
+
+  # No tests available on PyPi and Codeberg source.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dt8852" ];
+
+  meta = {
+    description = "Dt8852 is a cross-platform Python package and module for reading and controlling CEM DT-8852 and equivalent Sound Level Meter and Data Logger devices";
+    homepage = "https://codeberg.org/randysimons/dt8852";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "dt8852";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a285e53dbaa..768d43f79eda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4642,6 +4642,8 @@ self: super: with self; {
 
   dsnap = callPackage ../development/python-modules/dsnap { };
 
+  dt8852 = callPackage ../development/python-modules/dt8852 { };
+
   dtfabric = callPackage ../development/python-modules/dtfabric { };
 
   dtlssocket = callPackage ../development/python-modules/dtlssocket { };
