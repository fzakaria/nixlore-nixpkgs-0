From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmymoney: migrate to by-name, refactor
Date: Mon, 01 Sep 2025 16:04:57 +0000
Message-ID: <439244.patch.2dd1a60e560e@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244/commits/2dd1a60e560e5f1056b075c936bef023d5b6e0cf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/kmymoney/default.nix | 120 ------------------
 pkgs/by-name/km/kmymoney/package.nix          | 109 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 109 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/applications/office/kmymoney/default.nix
 create mode 100644 pkgs/by-name/km/kmymoney/package.nix

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
deleted file mode 100644
index fd5269818a53..000000000000
--- a/pkgs/applications/office/kmymoney/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-
-  cmake,
-  doxygen,
-  extra-cmake-modules,
-  graphviz,
-  kdoctools,
-  pkg-config,
-  wrapQtAppsHook,
-  autoPatchelfHook,
-
-  akonadi,
-  alkimia,
-  aqbanking,
-  gmp,
-  gwenhywfar,
-  karchive,
-  kcmutils,
-  kcontacts,
-  qtwebengine,
-  kdiagram,
-  kholidays,
-  kidentitymanagement,
-  kitemmodels,
-  libical,
-  libofx,
-  plasma-activities,
-  qgpgme,
-
-  sqlcipher,
-
-  # Needed for running tests:
-  xvfb-run,
-
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kmymoney";
-  version = "5.2.1";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kmymoney/${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-/q30C21MkNd+MnFqhY3SN2kIGGMQTYzqYpELHsPkM2s=";
-  };
-
-  cmakeFlags = [
-    "-DBUILD_WITH_QT6=1"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    extra-cmake-modules
-    graphviz
-    kdoctools
-    pkg-config
-    python3.pkgs.wrapPython
-    wrapQtAppsHook
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    akonadi
-    alkimia
-    aqbanking
-    gmp
-    gwenhywfar
-    karchive
-    kcmutils
-    kcontacts
-    qtwebengine
-    kdiagram
-    kholidays
-    kidentitymanagement
-    kitemmodels
-    libical
-    libofx
-    plasma-activities
-    qgpgme
-    sqlcipher
-
-    # Put it into buildInputs so that CMake can find it, even though we patch
-    # it into the interface later.
-    python3.pkgs.woob
-  ];
-
-  postPatch = ''
-    buildPythonPath "${python3.pkgs.woob}"
-    patchPythonScript "kmymoney/plugins/woob/interface/kmymoneywoob.py"
-
-    # Within the embedded Python interpreter, sys.argv is unavailable, so let's
-    # assign it to a dummy value so that the assignment of sys.argv[0] injected
-    # by patchPythonScript doesn't fail:
-    sed -i -e '1i import sys; sys.argv = [""]' \
-      "kmymoney/plugins/woob/interface/kmymoneywoob.py"
-  '';
-
-  # libpython is required by the python interpreter embedded in kmymoney, so we
-  # need to explicitly tell autoPatchelf about it.
-  postFixup = ''
-    patchelf --debug --add-needed libpython${python3.pythonVersion}.so \
-      "$out/bin/.kmymoney-wrapped"
-  '';
-
-  meta = {
-    description = "Personal finance manager for KDE";
-    mainProgram = "kmymoney";
-    homepage = "https://kmymoney.org/";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      aidalgol
-      das-g
-    ];
-  };
-}
diff --git a/pkgs/by-name/km/kmymoney/package.nix b/pkgs/by-name/km/kmymoney/package.nix
new file mode 100644
index 000000000000..035f8bf8431a
--- /dev/null
+++ b/pkgs/by-name/km/kmymoney/package.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  doxygen,
+  graphviz,
+  pkg-config,
+  autoPatchelfHook,
+  kdePackages,
+  alkimia,
+  aqbanking,
+  gmp,
+  gwenhywfar,
+  libical,
+  libofx,
+  sqlcipher,
+
+  # Needed for running tests:
+  xvfb-run,
+
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kmymoney";
+  version = "5.2.1";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kmymoney/${finalAttrs.version}/kmymoney-${finalAttrs.version}.tar.xz";
+    hash = "sha256-/q30C21MkNd+MnFqhY3SN2kIGGMQTYzqYpELHsPkM2s=";
+  };
+
+  cmakeFlags = [
+    "-DBUILD_WITH_QT6=1"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+    pkg-config
+    python3.pkgs.wrapPython
+  ]
+  ++ (with kdePackages; [
+    extra-cmake-modules
+    wrapQtAppsHook
+    kdoctools
+    autoPatchelfHook
+  ]);
+
+  buildInputs = [
+    alkimia
+    aqbanking
+    gmp
+    gwenhywfar
+    libical
+    libofx
+    sqlcipher
+  ]
+  ++ (with kdePackages; [
+    akonadi
+    karchive
+    kcmutils
+    kcontacts
+    qtwebengine
+    kdiagram
+    kholidays
+    kidentitymanagement
+    kitemmodels
+    plasma-activities
+    qgpgme
+  ])
+  ++ [
+    # Put it into buildInputs so that CMake can find it, even though we patch
+    # it into the interface later.
+    python3.pkgs.woob
+  ];
+
+  postPatch = ''
+    buildPythonPath "${python3.pkgs.woob}"
+    patchPythonScript "kmymoney/plugins/woob/interface/kmymoneywoob.py"
+
+    # Within the embedded Python interpreter, sys.argv is unavailable, so let's
+    # assign it to a dummy value so that the assignment of sys.argv[0] injected
+    # by patchPythonScript doesn't fail:
+    sed -i -e '1i import sys; sys.argv = [""]' \
+      "kmymoney/plugins/woob/interface/kmymoneywoob.py"
+  '';
+
+  # libpython is required by the python interpreter embedded in kmymoney, so we
+  # need to explicitly tell autoPatchelf about it.
+  postFixup = ''
+    patchelf --debug --add-needed libpython${python3.pythonVersion}.so \
+      "$out/bin/.kmymoney-wrapped"
+  '';
+
+  meta = {
+    description = "Personal finance manager for KDE";
+    mainProgram = "kmymoney";
+    homepage = "https://kmymoney.org/";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      aidalgol
+      das-g
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 943d0e66d934..f9c8b7ac70e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12077,8 +12077,6 @@ with pkgs;
     llvmPackages = llvmPackages_18;
   };
 
-  kmymoney = kdePackages.callPackage ../applications/office/kmymoney { };
-
   kotatogram-desktop =
     callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
       { };
