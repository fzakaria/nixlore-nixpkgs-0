From: "Emil Fresk" <emil.fresk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wxpython_4_3: init at 4.3.2
Date: Wed, 14 Oct 2026 09:34:20 +0000
Message-ID: <573953.patch.6136fcb8bd24@nixpkgs.nixlore.dev>
In-Reply-To: <573953@nixpkgs.nixlore.dev>
References: <573953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953/commits/6136fcb8bd24dfc62d19d0bc84df69850d6254a4
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/wxpython/4.3.nix           | 123 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/wxpython/4.3.nix

diff --git a/pkgs/development/python-modules/wxpython/4.3.nix b/pkgs/development/python-modules/wxpython/4.3.nix
new file mode 100644
index 000000000000..89215dd3fb92
--- /dev/null
+++ b/pkgs/development/python-modules/wxpython/4.3.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  setuptools,
+  fetchPypi,
+  replaceVars,
+
+  # build
+  autoPatchelfHook,
+  cython,
+  pkg-config,
+  python,
+  which,
+
+  # runtime
+  cairo,
+  gst_all_1,
+  gtk3,
+  libGL,
+  libGLU,
+  libsm,
+  libxinerama,
+  libxtst,
+  libxxf86vm,
+  libglvnd,
+  libgbm,
+  pango,
+  webkitgtk_4_1,
+  wxwidgets_3_3,
+  xorgproto,
+
+  # propagates
+  numpy,
+  pillow,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "wxpython";
+  version = "4.3.2";
+  pyproject = false;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-VTG6qTREiKFQgaay6utnrwR9EqgUz2V8CCNgzMNyBPs=";
+  };
+
+  patches = [
+    (replaceVars ./4.2-ctypes.patch {
+      libgdk = "${lib.getLib gtk3}/lib/libgdk-3${stdenv.hostPlatform.extensions.sharedLibrary}";
+      libpangocairo = "${lib.getLib pango}/lib/libpangocairo-1.0${stdenv.hostPlatform.extensions.sharedLibrary}";
+      libcairo = "${lib.getLib cairo}/lib/libcairo${stdenv.hostPlatform.extensions.sharedLibrary}";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cython
+    pkg-config
+    setuptools
+    which
+    wxwidgets_3_3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [
+    wxwidgets_3_3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    libGL
+    libGLU
+    libsm
+    libxinerama
+    libxtst
+    libxxf86vm
+    libglvnd
+    libgbm
+    webkitgtk_4_1
+    xorgproto
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+    six
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export PATH="${wxwidgets_3_3}/bin:$PATH"
+
+    ${python.pythonOnBuildForHost.interpreter} build.py -v --use_syswx build_py
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    ${python.pythonOnBuildForHost.interpreter} setup.py install --skip-build --prefix=$out
+    wrapPythonPrograms
+
+    runHook postInstall
+  '';
+
+  # The majority of the tests require a graphical environment.
+  doCheck = false;
+
+  pythonImportsCheck = [ "wx" ];
+
+  meta = {
+    changelog = "https://github.com/wxWidgets/Phoenix/blob/wxPython-${finalAttrs.version}/CHANGES.rst";
+    description = "Cross platform GUI toolkit for Python, Phoenix version";
+    homepage = "http://wxpython.org/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      wxWindowsException31
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..24f38b495176 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22801,6 +22801,8 @@ self: super: with self; {
     wxGTK = pkgs.wxwidgets_3_2.override { withWebKit = true; };
   };
 
+  wxpython_4_3 = callPackage ../development/python-modules/wxpython/4.3.nix { };
+
   wyoming = callPackage ../development/python-modules/wyoming { };
 
   x-transformers = callPackage ../development/python-modules/x-transformers { };
