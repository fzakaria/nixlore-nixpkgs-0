From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scikits-odes: fix tests
Date: Mon, 20 Apr 2026 09:02:40 +0000
Message-ID: <511691.patch.55fa17cbcb75@nixpkgs.nixlore.dev>
In-Reply-To: <511691@nixpkgs.nixlore.dev>
References: <511691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511691/commits/55fa17cbcb756273a64b0a814e20a4826b9570fb
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikits-odes/default.nix   | 13 +++++
 .../scikits-odes/numpy24-compat.patch         | 48 +++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikits-odes/numpy24-compat.patch

diff --git a/pkgs/development/python-modules/scikits-odes/default.nix b/pkgs/development/python-modules/scikits-odes/default.nix
index 43da95710011..bbbcd1fbebb2 100644
--- a/pkgs/development/python-modules/scikits-odes/default.nix
+++ b/pkgs/development/python-modules/scikits-odes/default.nix
@@ -17,6 +17,19 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/packages/scikits-odes";
 
+  patches = [
+    # https://github.com/bmcage/odes/pull/205
+    ./numpy24-compat.patch
+  ];
+
+  postPatch = ''
+    # scipy 1.17.x's rewritten VODE integrator have bugs such as:
+    # https://github.com/scipy/scipy/issues/24933
+    # revisit after new scipy release
+    substituteInPlace src/scikits/odes/tests/test_dae.py \
+      --replace-fail "StiffVODECompare," ""
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/scikits-odes/numpy24-compat.patch b/pkgs/development/python-modules/scikits-odes/numpy24-compat.patch
new file mode 100644
index 000000000000..1aa951ae2d55
--- /dev/null
+++ b/pkgs/development/python-modules/scikits-odes/numpy24-compat.patch
@@ -0,0 +1,48 @@
+diff --git a/src/scikits/odes/tests/test_user_return_vals_cvode.py b/src/scikits/odes/tests/test_user_return_vals_cvode.py
+index 58fae63..8866fe3 100644
+--- a/src/scikits/odes/tests/test_user_return_vals_cvode.py
++++ b/src/scikits/odes/tests/test_user_return_vals_cvode.py
+@@ -8,7 +8,7 @@ def normal_rhs(t, y, ydot):
+     ydot[0] = t
+ 
+ def complex_rhs(t, y, ydot):
+-    ydot[0] = t - y
++    ydot[0] = t - y[0]
+ 
+ def rhs_with_return(t, y, ydot):
+     ydot[0] = t
+diff --git a/src/scikits/odes/tests/test_user_return_vals_ida.py b/src/scikits/odes/tests/test_user_return_vals_ida.py
+index 0c38035..4ae4e70 100644
+--- a/src/scikits/odes/tests/test_user_return_vals_ida.py
++++ b/src/scikits/odes/tests/test_user_return_vals_ida.py
+@@ -5,17 +5,17 @@ from .. import dae
+ from ..sundials.ida import StatusEnumIDA
+ 
+ def normal_rhs(t, y, ydot, res):
+-    res[0] = ydot - t
++    res[0] = ydot[0] - t
+ 
+ def complex_rhs(t, y, ydot, res):
+-    res[0] = ydot - t + y
++    res[0] = ydot[0] - t + y[0]
+ 
+ def rhs_with_return(t, y, ydot, res):
+-    res[0] = ydot - t
++    res[0] = ydot[0] - t
+     return 0
+ 
+ def rhs_problem_late(t, y, ydot, res):
+-    res[0] = ydot - t
++    res[0] = ydot[0] - t
+     if t > 0.5:
+         return 1
+ 
+@@ -23,7 +23,7 @@ def rhs_problem_immediate(t, y, ydot, res):
+     return 1
+ 
+ def rhs_error_late(t, y, ydot, res):
+-    res[0] = ydot - t
++    res[0] = ydot[0] - t
+     if t > 0.5:
+         return -1
+ 
