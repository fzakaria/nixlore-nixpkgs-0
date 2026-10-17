From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.kaleido: 0.2.1 -> 1.5.0
Date: Sat, 17 Oct 2026 20:34:01 +0000
Message-ID: <575385.patch.eaa6dc3b8c36@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/eaa6dc3b8c36e03c97cfc4169593a1011e14043d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/plotly/kaleido/releases/tag/v1.5.0
---
 .../python-modules/kaleido/default.nix        | 194 ++++++++++--------
 1 file changed, 112 insertions(+), 82 deletions(-)

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index 5875c39af2ec..abc7bb9fa852 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -1,104 +1,134 @@
 {
   lib,
-  stdenv,
-  python,
   buildPythonPackage,
-  callPackage,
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
+  stdenv,
+
+  # build-system
+  setuptools_80,
+
+  # dependencies
+  choreographer,
+  chromium,
+  logistro,
+
+  # tests
+  pytestCheckHook,
+  async-timeout,
+  hypothesis,
+  numpy,
+  pandas,
+  pytest-asyncio,
+  pytest-order,
+  pytest-timeout,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kaleido";
-  version = "0.2.1";
-  format = "wheel";
-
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
-
-  nativeBuildInputs = (lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]) ++ [
-    makeWrapper
-  ];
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
+  version = "1.5.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "plotly";
+    repo = "Kaleido";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BXZs+gSja9E327YqsutzutUaB1NwrMDOyB2LbW5y/lM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/py";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools-git-versioning"' "" \
+      --replace-fail 'dynamic = ["version"]' "version = \"${finalAttrs.version}\""
+  '';
+
+  build-system = [ setuptools_80 ]; # requires `packaging`
+
+  dependencies = [
+    choreographer
+    logistro
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    chromium
   ];
 
   pythonImportsCheck = [ "kaleido" ];
 
-  postInstall = ''
-    # Expose kaleido binary
-    mkdir -p $out/bin
-    ln -s $out/${python.sitePackages}/kaleido/executable/bin/kaleido $out/bin/kaleido
-
-    # Relace bundled libraries with nixpkgs-packaged libraries
-    rm -rf $out/${python.sitePackages}/kaleido/executable/lib
-    mkdir -p $out/${python.sitePackages}/kaleido/executable/lib
-    ln -s ${expat}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-    ln -s ${nspr}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-    ln -s ${nss}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-    ln -s ${sqlite}/lib/* $out/${python.sitePackages}/kaleido/executable/lib/
-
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
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    chromium
+  ];
 
-  passthru.tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-    kaleido = callPackage ./tests.nix { };
-  };
+  checkInputs = [
+    async-timeout
+    hypothesis
+    numpy
+    pandas
+    pytest-asyncio
+    pytest-order
+    pytest-timeout
+  ];
+
+  # require plotly (which requires kaleido)
+  disabledTests = [
+    "test_all_methods_context"
+    "test_all_methods_non_context"
+    "test_calc_fig"
+    "test_force_cdn"
+    "test_headers_rendering_works"
+    "test_unreasonable_timeout"
+    "test_write_fig_from_object_async_generator"
+    "test_write_fig_from_object_bare_dictionary"
+    "test_write_fig_from_object_iterator"
+    "test_write_fig_from_object_return_modes"
+    "test_write_fig_from_object_sync_generator"
+
+    # choreographer.browsers._errors.BrowserFailedError
+    # (namely, can't launch a browser in the sandbox)
+    "test_headers_none_by_default"
+    "test_headers_stored_on_tabs"
+    "test_is_running_open_close_cycle"
+    "test_start_stop_sync_server_integration"
+
+    # Tries to load plotly.js from the CDN
+    "test_custom_mathjax_url"
+    "test_defaults_with_plotly_available"
+    "test_mathjax_false"
+    "test_other_scripts"
+  ];
+
+  disabledTestPaths = [
+    # Require plotly (which requires kaleido)
+    "tests/test_encoder_one_off.py"
+    "tests/test_large_fig.py"
+    "tests/test_public_api.py::test_async_api_functions[dict]"
+    "tests/test_public_api.py::test_async_api_functions[figure]"
+    "tests/test_public_api.py::test_sync_api_functions[dict]"
+    "tests/test_public_api.py::test_sync_api_functions[figure]"
+
+    # choreographer.browsers._errors.BrowserFailedError
+    # (namely, can't launch a browser in the sandbox)
+    "tests/test_kaleido.py::test_plotlyjs_mathjax_injection"
+    "tests/test_kaleido.py::test_tab_count_verification"
+  ];
 
   meta = {
     description = "Fast static image export for web-based visualization libraries with zero dependencies";
     homepage = "https://github.com/plotly/Kaleido";
-    changelog = "https://github.com/plotly/Kaleido/releases";
+    changelog = "https://github.com/plotly/Kaleido/releases/tag/${finalAttrs.src.tag}";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
       "aarch64-darwin"
     ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]; # Trust me, I'm not happy. But after literal hours of trying to reverse-engineer their build system and getting nowhere, I'll use the stupid binaries >:(
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pandapip1 ];
+    maintainers = with lib.maintainers; [
+      pandapip1
+      sarahec
+    ];
   };
-}
+})
