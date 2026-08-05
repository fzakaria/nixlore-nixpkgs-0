From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.patchright: 1.58.0 -> 1.64.4
Date: Wed, 05 Aug 2026 22:33:00 +0000
Message-ID: <549698.patch.246f83e6436b@nixpkgs.nixlore.dev>
In-Reply-To: <549698@nixpkgs.nixlore.dev>
References: <549698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549698/commits/246f83e6436bcd0b570faa4747274c17939b7084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/compare/v1.58.0...v1.64.4

Changelog: https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/releases/tag/vv1.64.4
---
 .../python-modules/patchright/default.nix     | 176 ++++++++++++++++--
 pkgs/top-level/python-packages.nix            |   2 +-
 2 files changed, 157 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
index a7d0c5dabae1..0c74e7b5b789 100644
--- a/pkgs/development/python-modules/patchright/default.nix
+++ b/pkgs/development/python-modules/patchright/default.nix
@@ -1,47 +1,183 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  playwright,
-  setuptools,
+  fetchzip,
+
+  # driver
+  jq,
+
+  # nativeBuildInputs
   toml,
+
+  # patches
+  replaceVars,
+  nodejs,
+  playwright-driver,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  greenlet,
+  pyee,
+
+  # tests
+  versionCheckHook,
+
+  python,
 }:
 
+let
+  # Patchright is built by patching the playwright-python source with a script from
+  # patchright-python, and bundling the patchright-core npm package as the driver.
+  # Mirrors upstream's release workflow:
+  # https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/blob/main/.github/workflows/patchright_release.yml
+  playwrightVersion = "1.64.0";
+  driverVersion = "1.64.3";
+
+  # Upstream doesn't tag patchright-python releases anymore
+  patcher = fetchFromGitHub {
+    owner = "Kaliiiiiiiiii-Vinyzu";
+    repo = "patchright-python";
+    rev = "8727f3b069a096104824c1ee0a03d61de74735ea";
+    hash = "sha256-iInjleWG8XSf9qQwhnYxP5iZBmjpVJWQiDGqBaHNV8U=";
+  };
+
+  driver = stdenv.mkDerivation {
+    pname = "patchright-core";
+    version = driverVersion;
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchzip {
+      url = "https://registry.npmjs.org/patchright-core/-/patchright-core-${driverVersion}.tgz";
+      hash = "sha256-KF7TDJ4RuX/yfUAvK8ZYf2Wsd8tlq4V1MUquN5Q5wV8=";
+    };
+
+    nativeBuildInputs = [ jq ];
+
+    # Same adjustments as playwright-driver, so that the nixpkgs browsers can be used
+    postPatch =
+      # Nixpkgs packages only the top-level browser revisions
+      ''
+        jq 'del(.browsers[].revisionOverrides)' browsers.json > browsers.json.tmp
+        mv browsers.json.tmp browsers.json
+      ''
+      # The dlopen library check uses ldconfig which doesn't work under Nix
+      + ''
+        substituteInPlace lib/coreBundle.js \
+          --replace-fail '["libGLESv2.so.2", "libx264.so"]' '[]'
+      '';
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r . "$out"
+
+      runHook postInstall
+    '';
+
+    meta = {
+      description = "Undetected version of the Playwright driver";
+      homepage = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright";
+      license = lib.licenses.asl20;
+      inherit (nodejs.meta) platforms;
+    };
+  };
+
+in
 buildPythonPackage (finalAttrs: {
   pname = "patchright";
-  version = "1.58.0";
+  version = "1.64.4";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Kaliiiiiiiiii-Vinyzu";
-    repo = "patchright-python";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-msV0CbVbTDSAB1BgxkUOpuzQDr8vMK2/wxJy1SSUU80=";
+    owner = "microsoft";
+    repo = "playwright-python";
+    tag = "v${playwrightVersion}";
+    hash = "sha256-BVgk+YS0CMVTmK1MQr3iEl+TQrGJXuhlYp4EG6Wd6PU=";
   };
 
-  build-system = [ setuptools ];
+  patches = [
+    # Use the driver from the Nix store (applied before the playwright -> patchright renaming)
+    (replaceVars ../playwright/driver-location.patch {
+      driver = "${driver}/cli.js";
+      nodejs = lib.getExe nodejs;
+    })
+  ];
+
+  postPatch =
+    # Unpin build-system requirements (before the patcher rewrites pyproject.toml)
+    ''
+      grep -q 'requires = \["setuptools==.*", "setuptools-scm==.*", "wheel==.*", "auditwheel==.*"\]' pyproject.toml
+      sed -i -e 's/requires = \["setuptools==.*", "setuptools-scm==.*", "wheel==.*", "auditwheel==.*"\]/requires = ["setuptools", "setuptools-scm"]/' pyproject.toml
+    ''
+    # The patcher expects the playwright-python source in ./playwright-python
+    + ''
+      mkdir "$NIX_BUILD_TOP/patcher"
+      cp ${patcher}/patch_python_package.py ${patcher}/README.md "$NIX_BUILD_TOP/patcher/"
+      ln -s "$PWD" "$NIX_BUILD_TOP/patcher/playwright-python"
+      pushd "$NIX_BUILD_TOP/patcher"
+      playwright_version="v${playwrightVersion}" \
+      patchright_version="${finalAttrs.version}" \
+      patchright_core_version="${driverVersion}" \
+        python patch_python_package.py
+      popd
+    ''
+    # setup.py downloads and extracts the driver, which is linked in postInstall instead
+    + ''
+      rm setup.py
+    '';
 
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # Required by the patcher script
+  nativeBuildInputs = [ toml ];
+
+  pythonRelaxDeps = [
+    "greenlet"
+    "pyee"
+  ];
   dependencies = [
-    playwright
-    toml
+    greenlet
+    pyee
   ];
 
-  # Module has no tests
-  doCheck = false;
+  postInstall = ''
+    ln -s ${driver} $out/${python.sitePackages}/patchright/driver
+  '';
 
-  # pythonImportsCheck disabled: module attempts filesystem writes at import time
-  pythonImportsCheck = [ ];
+  pythonImportsCheck = [
+    "patchright"
+    "patchright.async_api"
+    "patchright.sync_api"
+  ];
+
+  # Upstream tests require network access and browsers
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru = {
+    inherit driver;
+    # patchright-core uses the same browser revisions as the matching playwright-driver
+    inherit (playwright-driver) browsers;
+    # playwright-python, patchright-core and the patcher versions are coupled
+    skipBulkUpdate = true;
+  };
 
   meta = {
-    # From https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/blob/main/pyproject.toml:
-    #     Only for test Runs, does not relate to actual Patchright package
-    # To package the correct project, replicate the following GitHub workflow:
-    # https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/blob/main/.github/workflows/patchright_release.yml
-    broken = true;
     description = "Undetected Python version of the Playwright testing and automation library";
     homepage = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python";
-    changelog = "https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/releases/tag/v${finalAttrs.src.tag}";
+    changelog = "https://github.com/microsoft/playwright-python/releases/tag/v${playwrightVersion}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "patchright";
   };
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6e613b6226b..c7dca611909a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13507,7 +13507,7 @@ self: super: with self; {
 
   patchpy = callPackage ../development/python-modules/patchpy { };
 
-  patchright = callPackage ../development/python-modules/patchright { };
+  patchright = callPackage ../development/python-modules/patchright { inherit (pkgs) jq; };
 
   path = callPackage ../development/python-modules/path { };
 
