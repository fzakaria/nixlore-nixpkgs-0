From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] simulide_2_0_0: init at 2.0.0-R260501, refactor
Date: Sat, 05 Sep 2026 18:35:03 +0000
Message-ID: <560292.patch.59f69d13037d@nixpkgs.nixlore.dev>
In-Reply-To: <560292@nixpkgs.nixlore.dev>
References: <560292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560292/commits/59f69d13037d00cdb3292df0376b099d0facfe3f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 69 ++++++++++++++++------------
 pkgs/top-level/all-packages.nix      |  1 +
 2 files changed, 40 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index c111213f2356..1a07fe5490d6 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -48,6 +48,16 @@ let
         inherit rev;
       };
     };
+    "2.0.0" = rec {
+      release = "R${rev}";
+      rev = "260501";
+      src = fetchFromGitHub {
+        owner = "Arcachofo";
+        repo = "SimulIDE-dev";
+        rev = "504bf26c28b7523e9d3e407b324cd8ca1340cb0e";
+        hash = "sha256-8Pt7riSVZT1w7n2H4gdcjJ0JdsJybVV/8o1bgpdwdPo=";
+      };
+    };
   };
 in
 
@@ -84,13 +94,13 @@ stdenv.mkDerivation {
     # Note: the project file hardcodes a homebrew gcc compiler when using darwin
     #       which we don't want, so we just delete the relevant lines
     sed -i SimulIDE.pr* \
-      -e "s|^VERSION = .*$|VERSION = ${versionNum}|" \
-      -e "s|^RELEASE = .*$|RELEASE = ${release'}|" \
-      -e "s|^REV_NO = .*$|REV_NO = ${rev}|" \
-      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??????|" \
-      -e "/QMAKE_CC/d" \
-      -e "/QMAKE_CXX/d" \
-      -e "/QMAKE_LINK/d"
+      -e "s|^ *VERSION *=.*$|VERSION = ${versionNum}|" \
+      -e "s|^ *RELEASE *=.*$|RELEASE = ${release'}|" \
+      -e "s|^ *REV_NO *=.*$|REV_NO = ${rev}|" \
+      -e "s|^ *BUILD_DATE *=.*$|BUILD_DATE = ??????|" \
+      -e "/^ *QMAKE_CC *=/d" \
+      -e "/^ *QMAKE_CXX *=/d" \
+      -e "/^ *QMAKE_LINK *=/d"
 
     ${lib.optionalString (lib.versionOlder versionNum "1.0.0") ''
       # GCC 13 needs the <cstdint> header explicitly included
@@ -103,15 +113,17 @@ stdenv.mkDerivation {
     cd build_XX
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libsForQt5.qmake
     libsForQt5.wrapQtAppsHook
-  ];
+    libsForQt5.qttools # for lrelease command
 
-  buildInputs = [
+    # qmake needs doesn't seem to find QT modules from buildInputs
     libsForQt5.qtserialport
     libsForQt5.qtmultimedia
-    libsForQt5.qttools
   ]
   ++ lib.optionals (lib.versionOlder versionNum "1.1.0") [
     libsForQt5.qtscript
@@ -121,28 +133,32 @@ stdenv.mkDerivation {
     runHook preInstall
 
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
-      install -Dm644 ../${iconPath} $out/share/icons/hicolor/256x256/apps/simulide.png
+      install -Dm644 ../resources/simulide.desktop "$out/share/applications/simulide.desktop"
+      install -Dm644 ../${iconPath} "$out/share/icons/hicolor/256x256/apps/simulide.png"
     ''}
 
     pushd executables/SimulIDE_*
     ${
       if stdenv.hostPlatform.isDarwin then
         ''
-          mkdir -p $out/Applications
-          cp -r simulide.app $out/Applications
+          mkdir -p "$out/Applications"
+          cp -r simulide.app "$out/Applications"
         ''
       else if lib.versionOlder versionNum "1.0.0" then
         ''
-          mkdir -p $out/share/simulide $out/bin
-          cp -r share/simulide/* $out/share/simulide
-          cp bin/simulide $out/bin/simulide
+          install -Dm755 bin/simulide -t "$out/bin"
+          mkdir -p "$out/share/simulide"
+          cp -r share/simulide/* "$out/share/simulide"
+        ''
+      else if lib.versionOlder versionNum "2.0.0" then
+        ''
+          install -Dm755 simulide -t "$out/bin"
+          mkdir -p "$out/share/simulide"
+          cp -r data examples "$out/share/simulide"
         ''
       else
         ''
-          mkdir -p $out/share/simulide $out/bin
-          cp -r data examples $out/share/simulide
-          cp simulide $out/bin/simulide
+          install -Dm755 simulide -t "$out/bin"
         ''
     }
     popd
@@ -150,16 +166,6 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  # on darwin there are some binaries in the examples directory which
-  # accidentally get wrapped by wrapQtAppsHook so we do the wrapping manually instead
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin
-    wrapQtApp $out/Applications/simulide.app/Contents/MacOs/simulide
-    ln -s $out/Applications/simulide.app/Contents/MacOs/simulide $out/bin/simulide
-  '';
-
   meta = {
     description = "Simple real time electronic circuit simulator";
     longDescription = ''
@@ -177,6 +183,9 @@ stdenv.mkDerivation {
     ];
     platforms = [
       "x86_64-linux"
+    ]
+    ++ lib.optionals (lib.versionAtLeast versionNum "2.0.0") [
+      "aarch64-darwin"
     ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a95e5f762db..ddb062b746ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10257,6 +10257,7 @@ with pkgs;
   simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
   simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
   simulide_1_2_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.2.0"; };
+  simulide_2_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "2.0.0"; };
 
   # this is the same but without the (sizable) 3D models library
   kicad-small = kicad.override {
