From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipi: rename from i-pi
Date: Thu, 26 Nov 2026 06:41:00 +0000
Message-ID: <593458.patch.4085a9e94d0e@nixpkgs.nixlore.dev>
In-Reply-To: <593458@nixpkgs.nixlore.dev>
References: <593458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593458/commits/4085a9e94d0e1d50c7bd44e9ffb2c9784bb3fb18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit c0e601295dbebb6b9050625f060437576e7038a5)
---
 .../python-modules/i-pi/default.nix           | 73 -------------------
 .../python-modules/ipi/default.nix            | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 77 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/development/python-modules/i-pi/default.nix
 create mode 100644 pkgs/development/python-modules/ipi/default.nix

diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
deleted file mode 100644
index 91db8df66e81..000000000000
--- a/pkgs/development/python-modules/i-pi/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  fetchFromGitHub,
-  gfortran,
-  makeWrapper,
-  setuptools,
-  setuptools-scm,
-  numpy,
-  scipy,
-  distutils,
-  pytestCheckHook,
-  mock,
-  pytest-mock,
-  pythonAtLeast,
-}:
-
-buildPythonPackage rec {
-  pname = "i-pi";
-  version = "3.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "i-pi";
-    repo = "i-pi";
-    tag = "v${version}";
-    hash = "sha256-PGWgeLmYsVftPhjGTMvAzmKMpZo18ssgXYqZ+l48tfs=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  nativeBuildInputs = [
-    gfortran
-    makeWrapper
-  ];
-
-  dependencies = [
-    numpy
-    scipy
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    mock
-    pytest-mock
-  ]
-  ++ lib.optional (pythonAtLeast "3.12") distutils;
-
-  enabledTestPaths = [ "ipi_tests/unit_tests" ];
-  disabledTests = [
-    "test_driver_base"
-    "test_driver_forcebuild"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/i-pi \
-      --set IPI_ROOT $out
-  '';
-
-  meta = {
-    description = "Universal force engine for ab initio and force field driven (path integral) molecular dynamics";
-    license = with lib.licenses; [
-      gpl3Only
-      mit
-    ];
-    homepage = "https://ipi-code.org/";
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.sheepforce ];
-  };
-}
diff --git a/pkgs/development/python-modules/ipi/default.nix b/pkgs/development/python-modules/ipi/default.nix
new file mode 100644
index 000000000000..ecc73e12f101
--- /dev/null
+++ b/pkgs/development/python-modules/ipi/default.nix
@@ -0,0 +1,73 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  gfortran,
+  makeWrapper,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  scipy,
+  distutils,
+  pytestCheckHook,
+  mock,
+  pytest-mock,
+  pythonAtLeast,
+}:
+
+buildPythonPackage rec {
+  pname = "ipi";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "i-pi";
+    repo = "i-pi";
+    tag = "v${version}";
+    hash = "sha256-PGWgeLmYsVftPhjGTMvAzmKMpZo18ssgXYqZ+l48tfs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    gfortran
+    makeWrapper
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+    pytest-mock
+  ]
+  ++ lib.optional (pythonAtLeast "3.12") distutils;
+
+  enabledTestPaths = [ "ipi_tests/unit_tests" ];
+  disabledTests = [
+    "test_driver_base"
+    "test_driver_forcebuild"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/i-pi \
+      --set IPI_ROOT $out
+  '';
+
+  meta = {
+    description = "Universal force engine for ab initio and force field driven (path integral) molecular dynamics";
+    license = with lib.licenses; [
+      gpl3Only
+      mit
+    ];
+    homepage = "https://ipi-code.org/";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c2717244563..98ea0e6edda1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2039,7 +2039,7 @@ with pkgs;
 
   iperf = iperf3;
 
-  i-pi = with python3Packages; toPythonApplication i-pi;
+  i-pi = with python3Packages; toPythonApplication ipi;
 
   # ipscan is commonly known under the name angryipscanner
   angryipscanner = ipscan;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 431d6e97214c..b80154eac4ef 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -352,6 +352,7 @@ mapAliases {
   howdoi = throw "'howdoi' has been removed as it was unmaintained upstream"; # Added 2026-04-19
   HTSeq = throw "'HTSeq' has been renamed to/replaced by 'htseq'"; # Converted to throw 2025-10-29
   hypothesis_6_136 = throw "'hypothesis_6_136' has been removed as it's not needed anymore"; # Added 2026-08-26
+  i-pi = ipi; # added 2026-11-25
   ibmiotf = throw "'ibmiotf' has been removed as it was unmaintained upstream and the corresponding home-assistant integration was removed"; # Added 2026-05-04
   idna-ssl = throw "'idna-ssl' has been removed as it was archived upstream"; # Added 2026-04-23
   ignite = pytorch-ignite; # added 2026-11-17
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40a3908c1091..b13abfc4615c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8307,8 +8307,6 @@ self: super: with self; {
 
   hyrule = callPackage ../development/python-modules/hyrule { };
 
-  i-pi = callPackage ../development/python-modules/i-pi { };
-
   i2c-tools = callPackage ../development/python-modules/i2c-tools { inherit (pkgs) i2c-tools; };
 
   i2csense = callPackage ../development/python-modules/i2csense { };
@@ -8658,6 +8656,8 @@ self: super: with self; {
 
   ipfshttpclient = callPackage ../development/python-modules/ipfshttpclient { };
 
+  ipi = callPackage ../development/python-modules/ipi { };
+
   iplotx = callPackage ../development/python-modules/iplotx { };
 
   ipsw-parser = callPackage ../development/python-modules/ipsw-parser { };
