From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gpxsee: move to pkgs/by-name
Date: Wed, 10 Sep 2025 01:52:58 +0000
Message-ID: <441640.patch.a09a78fa11bd@nixpkgs.nixlore.dev>
In-Reply-To: <441640@nixpkgs.nixlore.dev>
References: <441640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441640/commits/a09a78fa11bdceae1da143c5378bd636ce2222e2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpxsee/default.nix | 78 -----------------------
 pkgs/by-name/gp/gpxsee/package.nix        | 72 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 72 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/misc/gpxsee/default.nix
 create mode 100644 pkgs/by-name/gp/gpxsee/package.nix

diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
deleted file mode 100644
index 2c01e96306de..000000000000
--- a/pkgs/applications/misc/gpxsee/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  nix-update-script,
-  qtbase,
-  qttools,
-  qtpositioning,
-  qtserialport,
-  qtsvg,
-  wrapQtAppsHook,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gpxsee";
-  version = "13.47";
-
-  src = fetchFromGitHub {
-    owner = "tumic0";
-    repo = "GPXSee";
-    tag = finalAttrs.version;
-    hash = "sha256-1waE0A70MsUaGttaxHcOO2aaeRdZ9ihc7ZeqJ+azH/0=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtpositioning
-    qtserialport
-    qtsvg
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-    wrapQtAppsHook
-    wrapGAppsHook3
-  ];
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    qtWrapperArgs+=(''${gappsWrapperArgs[@]})
-  '';
-
-  preConfigure = ''
-    lrelease gpxsee.pro
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv GPXSee.app $out/Applications
-    mkdir -p $out/bin
-    ln -s $out/Applications/GPXSee.app/Contents/MacOS/GPXSee $out/bin/gpxsee
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    changelog = "https://build.opensuse.org/package/view_file/home:tumic:GPXSee/gpxsee/gpxsee.changes";
-    description = "GPS log file viewer and analyzer";
-    mainProgram = "gpxsee";
-    homepage = "https://www.gpxsee.org/";
-    license = lib.licenses.gpl3Only;
-    longDescription = ''
-      GPXSee is a Qt-based GPS log file viewer and analyzer that supports
-      all common GPS log file formats.
-    '';
-    maintainers = with lib.maintainers; [
-      womfoo
-      sikmir
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/gp/gpxsee/package.nix b/pkgs/by-name/gp/gpxsee/package.nix
new file mode 100644
index 000000000000..3e414f88eadb
--- /dev/null
+++ b/pkgs/by-name/gp/gpxsee/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  qt6,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpxsee";
+  version = "13.47";
+
+  src = fetchFromGitHub {
+    owner = "tumic0";
+    repo = "GPXSee";
+    tag = finalAttrs.version;
+    hash = "sha256-1waE0A70MsUaGttaxHcOO2aaeRdZ9ihc7ZeqJ+azH/0=";
+  };
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtpositioning
+    qt6.qtserialport
+    qt6.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=(''${gappsWrapperArgs[@]})
+  '';
+
+  preConfigure = ''
+    lrelease gpxsee.pro
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv GPXSee.app $out/Applications
+    mkdir -p $out/bin
+    ln -s $out/Applications/GPXSee.app/Contents/MacOS/GPXSee $out/bin/gpxsee
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://build.opensuse.org/package/view_file/home:tumic:GPXSee/gpxsee/gpxsee.changes";
+    description = "GPS log file viewer and analyzer";
+    mainProgram = "gpxsee";
+    homepage = "https://www.gpxsee.org/";
+    license = lib.licenses.gpl3Only;
+    longDescription = ''
+      GPXSee is a Qt-based GPS log file viewer and analyzer that supports
+      all common GPS log file formats.
+    '';
+    maintainers = with lib.maintainers; [
+      womfoo
+      sikmir
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ebeb2aa8991..4ce505a6de74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11764,8 +11764,6 @@ with pkgs;
     withDoc = true;
   };
 
-  gpxsee = qt6Packages.callPackage ../applications/misc/gpxsee { };
-
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
   hachoir = with python3Packages; toPythonApplication hachoir;
