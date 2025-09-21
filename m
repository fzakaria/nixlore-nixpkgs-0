From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.ttnn: init
Date: Sun, 21 Sep 2025 00:32:15 +0000
Message-ID: <444813.patch.5410e415ab31@nixpkgs.nixlore.dev>
In-Reply-To: <444813@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813/commits/5410e415ab31e2d917918a88eda8d568dce6e7b4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ttnn/default.nix           | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/ttnn/default.nix

diff --git a/pkgs/development/python-modules/ttnn/default.nix b/pkgs/development/python-modules/ttnn/default.nix
new file mode 100644
index 000000000000..eb575fe07137
--- /dev/null
+++ b/pkgs/development/python-modules/ttnn/default.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  buildPythonPackage,
+  autoPatchelfHook,
+  tt-metal,
+  python,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  loguru,
+  networkx,
+  graphviz,
+  click,
+  pyyaml,
+  pydantic,
+}:
+buildPythonPackage {
+  pname = "ttnn";
+
+  inherit (tt-metal) src version;
+
+  pyproject = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    # For libstdc++
+    stdenv.cc.cc
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+    loguru
+    networkx
+    graphviz
+    click
+    pyyaml
+    pydantic
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==70.1.0" "setuptools>=70.1.0" \
+      --replace-fail "setuptools-scm==8.1.0" "setuptools-scm>=8.1.0"
+
+    patchShebangs build_metal.sh
+
+    export TT_FROM_PRECOMPILED_DIR=$(pwd)
+
+    cp -r ${tt-metal.build} build
+    chmod -R u+w build
+
+    cp ${tt-metal}/lib/_ttnn.so build/lib/
+
+    ln -s ${tt-metal}/libexec/tt-metalium/runtime runtime
+
+    sed -i 's|/opt/tenstorrent/sfpi|${tt-metal.sfpi}|g' ttnn/ttnn/library_tweaks.py
+  '';
+
+  postInstall = ''
+    patchelf --remove-rpath $out/${python.sitePackages}/ttnn/_ttnn.cpython-*
+    patchelf --add-rpath ${tt-metal}/lib $out/${python.sitePackages}/ttnn/_ttnn.cpython-*
+
+    # Needs to be empty so nobody gets a "ModuleNotFoundError: No module named 'tt_metal'"
+    echo "" > $out/${python.sitePackages}/tracy/__init__.py
+  '';
+
+  meta = tt-metal.meta // {
+    description = "Open source library of neural network operations built on the tt-metal programming model";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c52c2614bbf..97156335d87c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18766,6 +18766,8 @@ self: super: with self; {
 
   ttn-client = callPackage ../development/python-modules/ttn-client { };
 
+  ttnn = callPackage ../development/python-modules/ttnn { };
+
   ttp = callPackage ../development/python-modules/ttp { };
 
   ttp-templates = callPackage ../development/python-modules/ttp-templates { };
