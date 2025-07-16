From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cint: init at 1.0.0
Date: Wed, 16 Jul 2025 23:06:45 +0000
Message-ID: <425946.patch.525fa50d1096@nixpkgs.nixlore.dev>
In-Reply-To: <425946@nixpkgs.nixlore.dev>
References: <425946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425946/commits/525fa50d10961cc9226395ec02ee94c63fac8c23
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cint/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/cint/default.nix

diff --git a/pkgs/development/python-modules/cint/default.nix b/pkgs/development/python-modules/cint/default.nix
new file mode 100644
index 000000000000..e4ccc306ce77
--- /dev/null
+++ b/pkgs/development/python-modules/cint/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-scm,
+  wheel,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "cint";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ZvAm0oxG756pY1vlyzQlBsahr4DRHLHIgaiJjKQp/JE=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "C-like underflow/overflow and automatic type conversion semantics for ctypes.c_* types";
+    homepage = "https://github.com/disconnect3d/cint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ feyorsh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57da4cc27fa1..4cb44e2c0012 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2506,6 +2506,8 @@ self: super: with self; {
 
   cinemagoer = callPackage ../development/python-modules/cinemagoer { };
 
+  cint = callPackage ../development/python-modules/cint { };
+
   circuit-webhook = callPackage ../development/python-modules/circuit-webhook { };
 
   circuitbreaker = callPackage ../development/python-modules/circuitbreaker { };
