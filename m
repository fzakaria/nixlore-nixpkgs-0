From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ttnn: init at 0.79.0
Date: Sat, 03 Oct 2026 11:42:57 +0000
Message-ID: <569767.patch.c67b2f70e2a5@nixpkgs.nixlore.dev>
In-Reply-To: <569767@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767/commits/c67b2f70e2a5845d5b98f13a452bdb25be8623f8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ttnn/default.nix           | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/ttnn/default.nix

diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
new file mode 100644
index 000000000000..bd5e17d35292
--- /dev/null
+++ b/pkgs/development/python-modules/ttnn/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  pythonOlder,
+  tt-metal,
+  setuptools,
+  setuptools-scm,
+  click,
+  graphviz,
+  loguru,
+  ml-dtypes,
+  networkx,
+  numpy,
+  pandas,
+  pyyaml,
+  seaborn,
+}:
+
+let
+  tt-metal' = tt-metal.override { python3 = python; };
+in
+
+buildPythonPackage {
+  pname = "ttnn";
+  inherit (tt-metal') version src;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # nanobind builds _ttnn.so against the stable ABI targeting python 3.12+
+  disabled = pythonOlder "3.12";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==80.10.2" "setuptools" \
+      --replace-fail "setuptools-scm==8.1.0" "setuptools-scm"
+  '';
+
+  preBuild = ''
+    mkdir -p build/lib64 runtime
+    for f in _ttnn.so _ttnncpp.so libtt_metal.so libtt_stl.so; do
+      cp ${tt-metal'}/lib/$f build/lib64/
+    done
+    cp -P ${tt-metal'}/lib/libtt-umd.so* build/lib64/
+    ln -sfn lib64 build/lib
+
+    cp -r --no-preserve=ownership,mode ${tt-metal'}/libexec/tt-metalium/runtime/hw runtime/hw
+
+    export TT_FROM_PRECOMPILED_DIR="$PWD"
+  '';
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = tt-metal'.version;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [ "numpy" ];
+
+  dependencies = [
+    click
+    graphviz
+    loguru
+    ml-dtypes
+    networkx
+    numpy
+    pandas
+    pyyaml
+    seaborn
+  ];
+
+  postInstall = ''
+    mkdir -p $out/${python.sitePackages}/ttnn/runtime
+    ln -s ${tt-metal'.sfpi} $out/${python.sitePackages}/ttnn/runtime/sfpi
+  '';
+
+  pythonImportsCheck = [ "ttnn" ];
+
+  meta = {
+    description = "Python library and operator framework for Tenstorrent devices (TT-NN)";
+    homepage = "https://github.com/tenstorrent/tt-metal";
+    changelog = "https://github.com/tenstorrent/tt-metal/releases/tag/v${tt-metal'.version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ liberodark ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9508dcd6b317..ff2899d0b459 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21292,6 +21292,8 @@ self: super: with self; {
 
   ttn-client = callPackage ../development/python-modules/ttn-client { };
 
+  ttnn = callPackage ../development/python-modules/ttnn { inherit (pkgs) tt-metal; };
+
   ttp = callPackage ../development/python-modules/ttp { };
 
   ttp-templates = callPackage ../development/python-modules/ttp-templates { };
