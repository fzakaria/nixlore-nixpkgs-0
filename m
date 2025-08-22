From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-browser-gtk2: remove
Date: Fri, 22 Aug 2025 12:42:21 +0000
Message-ID: <435869.patch.6baf9b575cd4@nixpkgs.nixlore.dev>
In-Reply-To: <435869@nixpkgs.nixlore.dev>
References: <435869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435869/commits/6baf9b575cd4c0bcf8211e0c3dca74d402b32159
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/code-browser/default.nix          | 78 +++++++++----------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 36 insertions(+), 44 deletions(-)

diff --git a/pkgs/applications/editors/code-browser/default.nix b/pkgs/applications/editors/code-browser/default.nix
index 4528c6a33687..9eaffc603ca8 100644
--- a/pkgs/applications/editors/code-browser/default.nix
+++ b/pkgs/applications/editors/code-browser/default.nix
@@ -8,8 +8,6 @@
   withQt ? false,
   qtbase ? null,
   wrapQtAppsHook ? null,
-  withGtk2 ? false,
-  gtk2,
   withGtk3 ? false,
   gtk3,
   mkDerivation ? stdenv.mkDerivation,
@@ -19,7 +17,6 @@ let
 in
 assert onlyOneEnabled [
   withQt
-  withGtk2
   withGtk3
 ];
 mkDerivation rec {
@@ -29,46 +26,41 @@ mkDerivation rec {
     url = "https://tibleiz.net/download/code-browser-${version}-src.tar.gz";
     sha256 = "sha256-beCp4lx4MI1+hVgWp2h3piE/zu51zfwQdB5g7ImgmwY=";
   };
-  postPatch = ''
-    substituteInPlace Makefile --replace "LFLAGS=-no-pie" "LFLAGS=-no-pie -L."
-    patchShebangs .
-  ''
-  + lib.optionalString withQt ''
-    substituteInPlace libs/copper-ui/Makefile --replace "moc -o" "${qtbase.dev}/bin/moc -o"
-    substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: qt"
-  ''
-  + lib.optionalString withGtk2 ''
-    substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: gtk2"
-  ''
-  + lib.optionalString withGtk3 ''
-    substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: gtk"
-  '';
-  nativeBuildInputs = [
-    copper
-    python3
-    pkg-config
-  ]
-  ++ lib.optionals withGtk2 [ gtk2 ]
-  ++ lib.optionals withGtk3 [ gtk3 ]
-  ++ lib.optionals withQt [
-    qtbase
-    wrapQtAppsHook
-  ];
-  buildInputs =
-    lib.optionals withQt [ qtbase ]
-    ++ lib.optionals withGtk2 [ gtk2 ]
-    ++ lib.optionals withGtk3 [ gtk3 ];
-  makeFlags = [
-    "prefix=$(out)"
-    "COPPER=${copper}/bin/copper-elf64"
-    "with-local-libs"
-  ]
-  ++ lib.optionals withQt [
-    "QINC=${qtbase.dev}/include"
-    "UI=qt"
-  ]
-  ++ lib.optionals withGtk2 [ "UI=gtk2" ]
-  ++ lib.optionals withGtk3 [ "UI=gtk" ];
+  postPatch =
+    ''
+      substituteInPlace Makefile --replace "LFLAGS=-no-pie" "LFLAGS=-no-pie -L."
+      patchShebangs .
+    ''
+    + lib.optionalString withQt ''
+      substituteInPlace libs/copper-ui/Makefile --replace "moc -o" "${qtbase.dev}/bin/moc -o"
+      substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: qt"
+    ''
+    + lib.optionalString withGtk3 ''
+      substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: gtk"
+    '';
+  nativeBuildInputs =
+    [
+      copper
+      python3
+      pkg-config
+    ]
+    ++ lib.optionals withGtk3 [ gtk3 ]
+    ++ lib.optionals withQt [
+      qtbase
+      wrapQtAppsHook
+    ];
+  buildInputs = lib.optionals withQt [ qtbase ] ++ lib.optionals withGtk3 [ gtk3 ];
+  makeFlags =
+    [
+      "prefix=$(out)"
+      "COPPER=${copper}/bin/copper-elf64"
+      "with-local-libs"
+    ]
+    ++ lib.optionals withQt [
+      "QINC=${qtbase.dev}/include"
+      "UI=qt"
+    ]
+    ++ lib.optionals withGtk3 [ "UI=gtk" ];
 
   meta = with lib; {
     description = "Folding text editor, designed to hierarchically structure any kind of text file and especially source code";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 19f5a0cdd10d..b1038c86c554 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -619,6 +619,7 @@ mapAliases {
   cloudlogoffline = throw "cloudlogoffline has been removed"; # added 2025-05-18
   clwrapperFunction = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
   CoinMP = coinmp; # Added 2024-06-12
+  code-browser-gtk2 = throw "'code-browser-gtk2' has been removed because it rely on gtk2"; # Added 2025-08-22
   collada-dom = opencollada; # added 2024-02-21
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   colorpicker = throw "'colorpicker' has been removed due to lack of maintenance upstream. Consider using 'xcolor', 'gcolor3', 'eyedropper' or 'gpick' instead"; # Added 2024-10-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea1ae4d38951..4bfd2099e885 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2616,7 +2616,6 @@ with pkgs;
   cask-server = libsForQt5.callPackage ../applications/misc/cask-server { };
 
   code-browser-qt = libsForQt5.callPackage ../applications/editors/code-browser { withQt = true; };
-  code-browser-gtk2 = callPackage ../applications/editors/code-browser { withGtk2 = true; };
   code-browser-gtk = callPackage ../applications/editors/code-browser { withGtk3 = true; };
 
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
