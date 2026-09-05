From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymap3d: init at 3.2.0
Date: Sat, 05 Sep 2026 21:52:21 +0000
Message-ID: <560335.patch.679283fd1bf0@nixpkgs.nixlore.dev>
In-Reply-To: <560335@nixpkgs.nixlore.dev>
References: <560335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560335/commits/679283fd1bf08f6b7738bd11a390f40187e3f82f
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymap3d/default.nix        | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymap3d/default.nix

diff --git a/pkgs/development/python-modules/pymap3d/default.nix b/pkgs/development/python-modules/pymap3d/default.nix
new file mode 100644
index 000000000000..9d6526a0125c
--- /dev/null
+++ b/pkgs/development/python-modules/pymap3d/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # optional-dependencies
+  # core:
+  numpy,
+  python-dateutil,
+  # full:
+  astropy,
+  xarray,
+  # proj:
+  pyproj,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pymap3d";
+  version = "3.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "geospace-code";
+    repo = "pymap3d";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5H2gPt986lfP5/rB4222vAqbvfsQQdQ736N+GBaDM90=";
+  };
+
+  build-system = [ setuptools ];
+
+  optional-dependencies = {
+    core = [
+      numpy
+      python-dateutil
+    ];
+    full = [
+      astropy
+      xarray
+    ];
+    proj = [ pyproj ];
+  };
+
+  # tests missing an optional dependency skip themselves
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.core;
+
+  pythonImportsCheck = [ "pymap3d" ];
+
+  passthru.tests = {
+    # the full suite minus the matlab-engine tests
+    full = finalAttrs.finalPackage.overrideAttrs (old: {
+      nativeInstallCheckInputs =
+        old.nativeInstallCheckInputs
+        ++ finalAttrs.passthru.optional-dependencies.full
+        ++ finalAttrs.passthru.optional-dependencies.proj;
+    });
+  };
+
+  meta = {
+    description = "Pure Python 3-D coordinate conversions for geodesy and astrometry";
+    homepage = "https://github.com/geospace-code/pymap3d";
+    changelog = "https://github.com/geospace-code/pymap3d/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jfr ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..944894f01593 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15357,6 +15357,8 @@ self: super: with self; {
 
   pymanopt = callPackage ../development/python-modules/pymanopt { };
 
+  pymap3d = callPackage ../development/python-modules/pymap3d { };
+
   pymarshal = callPackage ../development/python-modules/pymarshal { };
 
   pymata-express = callPackage ../development/python-modules/pymata-express { };
