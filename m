From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.kaleido: 0.2.1 -> 1.5.0; python3Packages.{plotly,kaleido}-bootstrap: init to resolve bootstrap paradox
Date: Sat, 25 Oct 2025 03:18:05 +0000
Message-ID: <455432.patch.7150940d6e41@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432/commits/7150940d6e41b8c54f082b495682fd0370a045a9
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/kaleido/default.nix        | 144 ++++++++----------
 .../python-modules/kaleido/tests.nix          |   6 +
 pkgs/top-level/python-packages.nix            |  13 +-
 3 files changed, 82 insertions(+), 81 deletions(-)

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index 5875c39af2ec..03b329be7e3d 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -1,104 +1,88 @@
 {
   lib,
   stdenv,
-  python,
   buildPythonPackage,
   callPackage,
-  fetchurl,
-  autoPatchelfHook,
-  bash,
-  dejavu_fonts,
-  expat,
-  fontconfig,
-  lato,
-  libGL,
-  makeWrapper,
-  nspr,
-  nss,
-  sqlite,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-git-versioning,
+
+  # dependencies
+  choreographer,
+  logistro,
+  packaging,
+
+  # tests
+  async-timeout,
+  hypothesis,
+  numpy,
+  pandas,
+  plotly,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+
+  # Circular dependency on plotly; needs bootstrapping
+  withPlotly ? true,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kaleido";
-  version = "0.2.1";
-  format = "wheel";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "plotly";
+    repo = "Kaleido";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BXZs+gSja9E327YqsutzutUaB1NwrMDOyB2LbW5y/lM=";
+  };
 
-  src =
-    {
-      # This library is so cursed that I have to use fetchurl instead of fetchPypi. I am not happy.
-      x86_64-linux = fetchurl {
-        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-${version}-py2.py3-none-manylinux1_x86_64.whl";
-        hash = "sha256-qiHPG/HHj4+lCp99ReEAPDh709b+CnZ8+780S5W9w6g=";
-      };
-      aarch64-linux = fetchurl {
-        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-${version}-py2.py3-none-manylinux2014_aarch64.whl";
-        hash = "sha256-hFgZhEyAgslGnZwX5CYh+/hcKyN++KhuyKhSf5i2USo=";
-      };
-      aarch64-darwin = fetchurl {
-        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-${version}-py2.py3-none-macosx_11_0_arm64.whl";
-        hash = "sha256-u5pdH3EDV9XUMu4kDvZlim0STD5hCTWBe0tC2px4fAU=";
-      };
-    }
-    ."${stdenv.hostPlatform.system}"
-      or (throw "Unsupported system for ${pname}: ${stdenv.hostPlatform.system}");
+  sourceRoot = "${finalAttrs.src.name}/src/py";
 
-  nativeBuildInputs = (lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]) ++ [
-    makeWrapper
+  build-system = [
+    setuptools
+    setuptools-git-versioning
   ];
-  buildInputs = [
-    bash
-    dejavu_fonts
-    expat
-    fontconfig
-    lato
-    libGL
-    nspr
-    nss
-    sqlite
+
+  dependencies = [
+    choreographer
+    logistro
+    packaging
   ];
 
-  pythonImportsCheck = [ "kaleido" ];
+  nativeCheckInputs = [
+    async-timeout
+    hypothesis
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ]
+  ++ lib.optionals withPlotly [
+    numpy
+    pandas
+    plotly
+  ];
 
-  postInstall = ''
-    # Expose kaleido binary
-    mkdir -p $out/bin
-    ln -s $out/${python.sitePackages}/kaleido/executable/bin/kaleido $out/bin/kaleido
+  doCheck = withPlotly;
 
-    # Relace bundled libraries with nixpkgs-packaged libraries
-    rm -rf $out/${python.sitePackages}/kaleido/executable/lib
-    mkdir -p $out/${python.sitePackages}/kaleido/executable/lib
-    ln -s ${expat}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-    ln -s ${nspr}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-    ln -s ${nss}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-    ln -s ${sqlite}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
+  # Rendering launches a browser that can't run in the macOS build sandbox
+  # (see choreographer). Gated so it is only set when those checks run.
+  __noChroot = stdenv.hostPlatform.isDarwin && finalAttrs.doInstallCheck;
 
-    # Replace bundled font configuration with nixpkgs-packaged font configuration
-    rm -rf $out/${python.sitePackages}/kaleido/executable/etc/fonts
-    mkdir -p $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d
-    ln -s ${fontconfig.out}/etc/fonts/fonts.conf $out/${python.sitePackages}/kaleido/executable/etc/fonts/
-    ln -s ${fontconfig.out}/etc/fonts/conf.d/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    # Replace bundled swiftshader with libGL
-    rm -rf $out/${python.sitePackages}/kaleido/executable/bin/swiftshader
-    ln -s ${libGL}/lib $out/${python.sitePackages}/kaleido/executable/bin/swiftshader
-  '';
+  pythonImportsCheck = [ "kaleido" ];
 
-  passthru.tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-    kaleido = callPackage ./tests.nix { };
+  passthru.tests = {
+    irisplot = callPackage ./tests.nix { };
   };
 
   meta = {
-    description = "Fast static image export for web-based visualization libraries with zero dependencies";
+    description = "Fast static image export for web-based visualization libraries";
     homepage = "https://github.com/plotly/Kaleido";
-    changelog = "https://github.com/plotly/Kaleido/releases";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]; # Trust me, I'm not happy. But after literal hours of trying to reverse-engineer their build system and getting nowhere, I'll use the stupid binaries >:(
+    changelog = "https://github.com/plotly/Kaleido/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pandapip1 ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
index 1b68b2a68ee9..456c48345fe8 100644
--- a/pkgs/development/python-modules/kaleido/tests.nix
+++ b/pkgs/development/python-modules/kaleido/tests.nix
@@ -1,5 +1,8 @@
 {
+  stdenv,
   runCommand,
+  makeFontsConf,
+  dejavu_fonts,
   python,
   plotly,
   pandas,
@@ -13,4 +16,7 @@ runCommand "${kaleido.pname}-tests" {
     pandas
     kaleido
   ];
+  FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ dejavu_fonts ]; };
+  # Rendering launches a browser that can't run in the macOS sandbox.
+  __noChroot = stdenv.hostPlatform.isDarwin;
 } "python3 ${./tests.py}"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9ca0ab1d53c..fe28c05ddf7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9190,7 +9190,14 @@ self: super: with self; {
 
   kaldi-native-fbank = callPackage ../development/python-modules/kaldi-native-fbank { };
 
-  kaleido = callPackage ../development/python-modules/kaleido { };
+  kaleido = callPackage ../development/python-modules/kaleido {
+    plotly = plotly-bootstrap;
+  };
+
+  kaleido-bootstrap = callPackage ../development/python-modules/kaleido {
+    plotly = null;
+    withPlotly = false;
+  };
 
   kalshi-python = callPackage ../development/python-modules/kalshi-python { };
 
@@ -13892,6 +13899,10 @@ self: super: with self; {
 
   plotly = callPackage ../development/python-modules/plotly { };
 
+  plotly-bootstrap = callPackage ../development/python-modules/plotly {
+    kaleido = kaleido-bootstrap;
+  };
+
   plotnine = callPackage ../development/python-modules/plotnine { };
 
   plotpy = callPackage ../development/python-modules/plotpy { };
