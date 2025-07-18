From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chessx: migrate to by-name
Date: Fri, 18 Jul 2025 13:56:27 +0000
Message-ID: <426392.patch.acde73bf026d@nixpkgs.nixlore.dev>
In-Reply-To: <426392@nixpkgs.nixlore.dev>
References: <426392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426392/commits/acde73bf026db18d7f5e053c08f3cd5b59dade9f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chessx/package.nix | 74 ++++++++++++++++++++++++++++++
 pkgs/games/chessx/default.nix      | 74 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/ch/chessx/package.nix
 delete mode 100644 pkgs/games/chessx/default.nix

diff --git a/pkgs/by-name/ch/chessx/package.nix b/pkgs/by-name/ch/chessx/package.nix
new file mode 100644
index 000000000000..e76cccc68532
--- /dev/null
+++ b/pkgs/by-name/ch/chessx/package.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  lib,
+  pkg-config,
+  zlib,
+  qtbase,
+  qtsvg,
+  qttools,
+  qtmultimedia,
+  qmake,
+  fetchpatch,
+  fetchurl,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chessx";
+  version = "1.6.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/chessx/chessx-${finalAttrs.version}.tgz";
+    hash = "sha256-76YOe1WpB+vdEoEKGTHeaWJLpCVE4RoyYu1WLy3Dxhg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    qtsvg
+    qttools
+    zlib
+  ];
+
+  patches =
+    # needed to backport patches to successfully build, due to broken release
+    let
+      repo = "https://github.com/Isarhamster/chessx/";
+    in
+    [
+      (fetchpatch {
+        url = "${repo}/commit/9797d46aa28804282bd58ce139b22492ab6881e6.diff";
+        hash = "sha256-RnIf6bixvAvyp1CKuri5LhgYFqhDNiAVYWUmSUDMgVw=";
+      })
+      (fetchpatch {
+        url = "${repo}/commit/4fab4d2f649d1cae2b54464c4e28337d1f20c214.diff";
+        hash = "sha256-EJVHricN+6uabKLfn77t8c7JjO7tMmZGsj7ZyQUGcXA=";
+      })
+    ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 release/chessx -t "$out/bin"
+    install -Dm444 unix/chessx.desktop -t "$out/share/applications"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://chessx.sourceforge.io/";
+    description = "Browse and analyse chess games";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ luispedro ];
+    platforms = platforms.linux;
+    mainProgram = "chessx";
+  };
+})
diff --git a/pkgs/games/chessx/default.nix b/pkgs/games/chessx/default.nix
deleted file mode 100644
index e76cccc68532..000000000000
--- a/pkgs/games/chessx/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  pkg-config,
-  zlib,
-  qtbase,
-  qtsvg,
-  qttools,
-  qtmultimedia,
-  qmake,
-  fetchpatch,
-  fetchurl,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "chessx";
-  version = "1.6.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/chessx/chessx-${finalAttrs.version}.tgz";
-    hash = "sha256-76YOe1WpB+vdEoEKGTHeaWJLpCVE4RoyYu1WLy3Dxhg=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtsvg
-    qttools
-    zlib
-  ];
-
-  patches =
-    # needed to backport patches to successfully build, due to broken release
-    let
-      repo = "https://github.com/Isarhamster/chessx/";
-    in
-    [
-      (fetchpatch {
-        url = "${repo}/commit/9797d46aa28804282bd58ce139b22492ab6881e6.diff";
-        hash = "sha256-RnIf6bixvAvyp1CKuri5LhgYFqhDNiAVYWUmSUDMgVw=";
-      })
-      (fetchpatch {
-        url = "${repo}/commit/4fab4d2f649d1cae2b54464c4e28337d1f20c214.diff";
-        hash = "sha256-EJVHricN+6uabKLfn77t8c7JjO7tMmZGsj7ZyQUGcXA=";
-      })
-    ];
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 release/chessx -t "$out/bin"
-    install -Dm444 unix/chessx.desktop -t "$out/share/applications"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://chessx.sourceforge.io/";
-    description = "Browse and analyse chess games";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ luispedro ];
-    platforms = platforms.linux;
-    mainProgram = "chessx";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5a5df1edd29..d339275c9c87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14615,8 +14615,6 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  chessx = libsForQt5.callPackage ../games/chessx { };
-
   chiaki = libsForQt5.callPackage ../games/chiaki { };
 
   chiaki-ng = kdePackages.callPackage ../games/chiaki-ng { };
