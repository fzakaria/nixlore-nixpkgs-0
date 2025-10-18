From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] airwave: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:52 +0000
Message-ID: <453254.patch.e80781d34ca9@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/e80781d34ca9537f8b4ce85333f161ae49d6e306
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/airwave/default.nix | 102 --------------------
 pkgs/by-name/ai/airwave/package.nix         |  98 +++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 98 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/applications/audio/airwave/default.nix
 create mode 100644 pkgs/by-name/ai/airwave/package.nix

diff --git a/pkgs/applications/audio/airwave/default.nix b/pkgs/applications/audio/airwave/default.nix
deleted file mode 100644
index 9789485488be..000000000000
--- a/pkgs/applications/audio/airwave/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  multiStdenv,
-  fetchFromGitHub,
-  requireFile,
-  unzip,
-  wine,
-  cmake,
-  makeWrapper,
-  wrapQtAppsHook,
-  file,
-  libX11,
-  qt5,
-  vst2-sdk,
-}:
-
-let
-  version = "1.3.3";
-
-  airwave-src = fetchFromGitHub {
-    owner = "phantom-code";
-    repo = "airwave";
-    rev = version;
-    sha256 = "1ban59skw422mak3cp57lj27hgq5d3a4f6y79ysjnamf8rpz9x4s";
-  };
-
-  wine-wow64 = wine.override {
-    wineRelease = "stable";
-    wineBuild = "wineWow";
-  };
-
-  wine-xembed = wine-wow64.overrideDerivation (oldAttrs: {
-    patchFlags = [ "-p2" ];
-    patches = [ "${airwave-src}/fix-xembed-wine-windows.patch" ];
-  });
-
-in
-
-multiStdenv.mkDerivation {
-  pname = "airwave";
-  inherit version;
-
-  src = airwave-src;
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    file
-    libX11
-    qt5.qtbase
-    wine-xembed
-  ];
-
-  postPatch = ''
-    # Binaries not used directly should land in libexec/.
-    substituteInPlace src/common/storage.cpp --replace '"/bin"' '"/libexec"'
-
-    # For airwave-host-32.exe.so, point wineg++ to 32-bit versions of
-    # these libraries, as $NIX_LDFLAGS contains only 64-bit ones.
-    substituteInPlace src/host/CMakeLists.txt --replace '-m32' \
-      '-m32 -L${wine-xembed}/lib -L${wine-xembed}/lib/wine -L${multiStdenv.cc.libc.out}/lib/32'
-  '';
-
-  # libstdc++.so link gets lost in 64-bit executables during
-  # shrinking.
-  dontPatchELF = true;
-
-  # Cf. https://github.com/phantom-code/airwave/issues/57
-  hardeningDisable = [ "format" ];
-
-  cmakeFlags = [ "-DVSTSDK_PATH=${vst2-sdk}" ];
-
-  postInstall = ''
-    mv $out/bin $out/libexec
-    mkdir $out/bin
-    mv $out/libexec/airwave-manager $out/bin
-    wrapProgram $out/libexec/airwave-host-32.exe --set WINELOADER ${wine-xembed}/bin/wine
-    wrapProgram $out/libexec/airwave-host-64.exe --set WINELOADER ${wine-xembed}/bin/wine64
-  '';
-
-  meta = {
-    description = "WINE-based VST bridge for Linux VST hosts";
-    longDescription = ''
-      Airwave is a wine based VST bridge, that allows for the use of
-      Windows 32- and 64-bit VST 2.4 audio plugins with Linux VST
-      hosts. Due to the use of shared memory, only one extra copying
-      is made for each data transfer. Airwave also uses the XEMBED
-      protocol to correctly embed the plugin editor into the host
-      window.
-    '';
-    homepage = "https://github.com/phantom-code/airwave";
-    license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ michalrus ];
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/by-name/ai/airwave/package.nix b/pkgs/by-name/ai/airwave/package.nix
new file mode 100644
index 000000000000..688088085810
--- /dev/null
+++ b/pkgs/by-name/ai/airwave/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  multiStdenv,
+  fetchFromGitHub,
+  wine,
+  cmake,
+  makeWrapper,
+  file,
+  libX11,
+  qt5,
+  vst2-sdk,
+}:
+
+let
+  version = "1.3.3";
+
+  airwave-src = fetchFromGitHub {
+    owner = "phantom-code";
+    repo = "airwave";
+    rev = version;
+    sha256 = "1ban59skw422mak3cp57lj27hgq5d3a4f6y79ysjnamf8rpz9x4s";
+  };
+
+  wine-wow64 = wine.override {
+    wineRelease = "stable";
+    wineBuild = "wineWow";
+  };
+
+  wine-xembed = wine-wow64.overrideDerivation (oldAttrs: {
+    patchFlags = [ "-p2" ];
+    patches = [ "${airwave-src}/fix-xembed-wine-windows.patch" ];
+  });
+
+in
+
+multiStdenv.mkDerivation {
+  pname = "airwave";
+  inherit version;
+
+  src = airwave-src;
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    file
+    libX11
+    qt5.qtbase
+    wine-xembed
+  ];
+
+  postPatch = ''
+    # Binaries not used directly should land in libexec/.
+    substituteInPlace src/common/storage.cpp --replace '"/bin"' '"/libexec"'
+
+    # For airwave-host-32.exe.so, point wineg++ to 32-bit versions of
+    # these libraries, as $NIX_LDFLAGS contains only 64-bit ones.
+    substituteInPlace src/host/CMakeLists.txt --replace '-m32' \
+      '-m32 -L${wine-xembed}/lib -L${wine-xembed}/lib/wine -L${multiStdenv.cc.libc.out}/lib/32'
+  '';
+
+  # libstdc++.so link gets lost in 64-bit executables during
+  # shrinking.
+  dontPatchELF = true;
+
+  # Cf. https://github.com/phantom-code/airwave/issues/57
+  hardeningDisable = [ "format" ];
+
+  cmakeFlags = [ "-DVSTSDK_PATH=${vst2-sdk}" ];
+
+  postInstall = ''
+    mv $out/bin $out/libexec
+    mkdir $out/bin
+    mv $out/libexec/airwave-manager $out/bin
+    wrapProgram $out/libexec/airwave-host-32.exe --set WINELOADER ${wine-xembed}/bin/wine
+    wrapProgram $out/libexec/airwave-host-64.exe --set WINELOADER ${wine-xembed}/bin/wine64
+  '';
+
+  meta = {
+    description = "WINE-based VST bridge for Linux VST hosts";
+    longDescription = ''
+      Airwave is a wine based VST bridge, that allows for the use of
+      Windows 32- and 64-bit VST 2.4 audio plugins with Linux VST
+      hosts. Due to the use of shared memory, only one extra copying
+      is made for each data transfer. Airwave also uses the XEMBED
+      protocol to correctly embed the plugin editor into the host
+      window.
+    '';
+    homepage = "https://github.com/phantom-code/airwave";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ michalrus ];
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51a91071871a..48139b2bf2de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10764,8 +10764,6 @@ with pkgs;
     pdfstudioviewer
     ;
 
-  airwave = libsForQt5.callPackage ../applications/audio/airwave { };
-
   androidStudioPackages = recurseIntoAttrs (callPackage ../applications/editors/android-studio { });
   android-studio = androidStudioPackages.stable;
   android-studio-full = android-studio.full;
