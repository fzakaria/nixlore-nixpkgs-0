From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] pymol: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:24 +0000
Message-ID: <573090.patch.bac8cf2ed33c@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/bac8cf2ed33c25088dd4d61f82dec8aaaedb5448
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pymol/package.nix | 91 +++++++++++++++----------------
 1 file changed, 45 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/py/pymol/package.nix b/pkgs/by-name/py/pymol/package.nix
index 7f190f3019eb..4dcb3532d1d5 100644
--- a/pkgs/by-name/py/pymol/package.nix
+++ b/pkgs/by-name/py/pymol/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   fetchpatch2,
   makeDesktopItem,
+  copyDesktopItems,
   cmake,
   python3Packages,
   netcdf,
@@ -17,43 +18,19 @@
   msgpack-cxx,
   qt5,
 }:
+
 let
-  pname = "pymol";
   description = "Python-enhanced molecular graphics tool";
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    desktopName = "PyMol Molecular Graphics System";
-    genericName = "Molecular Modeler";
-    comment = description;
-    icon = pname;
-    mimeTypes = [
-      "chemical/x-pdb"
-      "chemical/x-mdl-molfile"
-      "chemical/x-mol2"
-      "chemical/seq-aa-fasta"
-      "chemical/seq-na-fasta"
-      "chemical/x-xyz"
-      "chemical/x-mdl-sdf"
-    ];
-    categories = [
-      "Graphics"
-      "Education"
-      "Science"
-      "Chemistry"
-    ];
-  };
 in
-python3Packages.buildPythonApplication rec {
-  inherit pname;
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pymol";
   version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "schrodinger";
     repo = "pymol-open-source";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-2C9kUpNfK9g7ehmk83iUVqqz4gn4wKO3lW5rSduFP6U=";
   };
 
@@ -91,6 +68,32 @@ python3Packages.buildPythonApplication rec {
       --replace-fail '"cmake>=3.13.3",' ""
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      exec = finalAttrs.pname;
+      desktopName = "PyMol Molecular Graphics System";
+      genericName = "Molecular Modeler";
+      comment = description;
+      icon = finalAttrs.pname;
+      mimeTypes = [
+        "chemical/x-pdb"
+        "chemical/x-mdl-molfile"
+        "chemical/x-mol2"
+        "chemical/seq-aa-fasta"
+        "chemical/seq-na-fasta"
+        "chemical/x-xyz"
+        "chemical/x-mdl-sdf"
+      ];
+      categories = [
+        "Graphics"
+        "Education"
+        "Science"
+        "Chemistry"
+      ];
+    })
+  ];
+
   env.PREFIX_PATH = lib.optionalString (!stdenv.hostPlatform.isDarwin) "${msgpack-cxx}";
   build-system = [ python3Packages.setuptools ];
   dontUseCmakeConfigure = true;
@@ -98,6 +101,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     cmake
     qt5.wrapQtAppsHook
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -121,23 +125,18 @@ python3Packages.buildPythonApplication rec {
 
   env.NIX_CFLAGS_COMPILE = "-I ${libxml2.dev}/include/libxml2";
 
-  postInstall =
-    with python3Packages;
-    ''
-      wrapProgram $out/bin/pymol \
-        --prefix PYTHONPATH : ${
-          lib.makeSearchPathOutput "lib" python3Packages.python.sitePackages [
-            pyqt5
-            pyqt5.pyqt5-sip
-          ]
-        }
-
-      mkdir -p "$out/share/icons/"
-      ln -s $out/${python3Packages.python.sitePackages}/pymol/pymol_path/data/pymol/icons/icon2.svg "$out/share/icons/pymol.svg"
-    ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      cp -r "${desktopItem}/share/applications/" "$out/share/"
-    '';
+  postInstall = with python3Packages; ''
+    wrapProgram $out/bin/pymol \
+      --prefix PYTHONPATH : ${
+        lib.makeSearchPathOutput "lib" python3Packages.python.sitePackages [
+          pyqt5
+          pyqt5.pyqt5-sip
+        ]
+      }
+
+    mkdir -p "$out/share/icons/"
+    ln -s $out/${python3Packages.python.sitePackages}/pymol/pymol_path/data/pymol/icons/icon2.svg "$out/share/icons/pymol.svg"
+  '';
 
   pythonImportsCheck = [ "pymol" ];
 
@@ -192,4 +191,4 @@ python3Packages.buildPythonApplication rec {
       samlich
     ];
   };
-}
+})
