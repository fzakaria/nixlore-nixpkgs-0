From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] python3Packages.vprof: migrate to by-name
Date: Fri, 23 Jan 2026 01:29:02 +0000
Message-ID: <482889.patch.198064b00a59@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/198064b00a59bbb8ee6bc7c658513436ba83a534
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vprof/package.nix             |  5 +++
 pkgs/by-name/vp/vprof/unwrapped.nix           | 41 +++++++++++++++++++
 .../python-modules/vprof/default.nix          | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 47 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/vp/vprof/package.nix
 create mode 100644 pkgs/by-name/vp/vprof/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/vprof/default.nix

diff --git a/pkgs/by-name/vp/vprof/package.nix b/pkgs/by-name/vp/vprof/package.nix
new file mode 100644
index 000000000000..fb067fdc7ecb
--- /dev/null
+++ b/pkgs/by-name/vp/vprof/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.vprof
diff --git a/pkgs/by-name/vp/vprof/unwrapped.nix b/pkgs/by-name/vp/vprof/unwrapped.nix
new file mode 100644
index 000000000000..d2e502dde7de
--- /dev/null
+++ b/pkgs/by-name/vp/vprof/unwrapped.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  psutil,
+}:
+
+buildPythonPackage rec {
+  pname = "vprof";
+  version = "0.38";
+  pyproject = true;
+
+  # We use the Pypi source rather than the GitHub ones because the former include the javascript
+  # dependency for the UI.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-fxAAkS7rekUMfJTTzJZzmvRa0P8B1avMCwmhddQP+ts=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [ psutil ];
+
+  pythonImportsCheck = [ "vprof" ];
+
+  # The tests are not included in the Pypi sources
+  doCheck = false;
+
+  meta = {
+    description = "Visual profiler for Python";
+    homepage = "https://github.com/nvdv/vprof";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "vprof";
+  };
+}
diff --git a/pkgs/development/python-modules/vprof/default.nix b/pkgs/development/python-modules/vprof/default.nix
deleted file mode 100644
index d2e502dde7de..000000000000
--- a/pkgs/development/python-modules/vprof/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  wheel,
-  psutil,
-}:
-
-buildPythonPackage rec {
-  pname = "vprof";
-  version = "0.38";
-  pyproject = true;
-
-  # We use the Pypi source rather than the GitHub ones because the former include the javascript
-  # dependency for the UI.
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-fxAAkS7rekUMfJTTzJZzmvRa0P8B1avMCwmhddQP+ts=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-    wheel
-  ];
-
-  propagatedBuildInputs = [ psutil ];
-
-  pythonImportsCheck = [ "vprof" ];
-
-  # The tests are not included in the Pypi sources
-  doCheck = false;
-
-  meta = {
-    description = "Visual profiler for Python";
-    homepage = "https://github.com/nvdv/vprof";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    mainProgram = "vprof";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08ec77a01156..547c2389bae0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1032,8 +1032,6 @@ with pkgs;
     defaultGuiType = "qt5";
   };
 
-  vprof = with python3Packages; toPythonApplication vprof;
-
   waydroid-nftables = waydroid.override { withNftables = true; };
 
   winbox = winbox3;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26fe4328ca77..ffe2acf1358e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20762,7 +20762,7 @@ self: super: with self; {
 
   vpk = callPackage ../development/python-modules/vpk { };
 
-  vprof = callPackage ../development/python-modules/vprof { };
+  vprof = callPackage ../by-name/vp/vprof/unwrapped.nix { };
 
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
