From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcef: drop
Date: Wed, 05 Nov 2025 10:01:49 +0000
Message-ID: <458774.patch.e538beb4aca2@nixpkgs.nixlore.dev>
In-Reply-To: <458774@nixpkgs.nixlore.dev>
References: <458774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458774/commits/e538beb4aca2c075da5ca5824378e037625db2b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/obs-studio/default.nix |  39 ++--
 pkgs/by-name/bo/bolt-launcher/package.nix     |  15 +-
 pkgs/by-name/ce/cef-binary/package.nix        | 111 +++++++++++-
 pkgs/by-name/ce/cef-binary/update.sh          |  43 +++++
 .../li/linux-wallpaperengine/package.nix      |  16 +-
 .../compilers/jetbrains-jdk/jcef.nix          |  91 ++--------
 pkgs/development/libraries/libcef/default.nix | 168 ------------------
 pkgs/development/libraries/libcef/update.sh   |  43 -----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 10 files changed, 207 insertions(+), 322 deletions(-)
 create mode 100755 pkgs/by-name/ce/cef-binary/update.sh
 delete mode 100644 pkgs/development/libraries/libcef/default.nix
 delete mode 100755 pkgs/development/libraries/libcef/update.sh

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 64938df8bbbd..ba5818198996 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -7,6 +7,7 @@
   nv-codec-headers-12,
   fetchFromGitHub,
   fetchpatch2,
+  fetchurl,
   addDriverRunpath,
   autoAddDriverRunpath,
   cudaSupport ? config.cudaSupport,
@@ -68,19 +69,33 @@
 let
   inherit (lib) optional optionals;
 
-  cef = cef-binary.overrideAttrs (oldAttrs: {
-    version = "138.0.17";
-    __intentionallyOverridingVersion = true; # `cef-binary` uses the overridden `srcHash` values in its source FOD
-    gitRevision = "ac9b751";
-    chromiumVersion = "138.0.7204.97";
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
 
-    srcHash =
-      {
-        aarch64-linux = "sha256-kdO7c9oUfv0HK8wTmvYzw9S6EapnSGEQNCGN9D1JSL0=";
-        x86_64-linux = "sha256-3qgIhen6l/kxttyw0z78nmwox62riVhlmFSGPkUot7g=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-  });
+  cef = cef-binary.overrideAttrs (
+    oldAttrs:
+    let
+      version = "6533";
+      revision = "6";
+    in
+    {
+      inherit version;
+
+      src = fetchurl {
+        url = "https://cdn-fastly.obsproject.com/downloads/cef_binary_${version}_linux_${
+          selectSystem {
+            aarch64-linux = "aarch64";
+            x86_64-linux = "x86_64";
+          }
+        }_v${revision}.tar.xz";
+        hash = selectSystem {
+          aarch64-linux = "sha256-ZCUURp6qKaXIh4kQhNLnP33C10Bfffp3JrLbwkswmZk=";
+          x86_64-linux = "sha256-eWMzVRmhnM3FIz9zNMWrAjAm4vPpoMxBcAfAnYZggUY=";
+        };
+      };
+    }
+  );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index acedcd6ca3a8..e9a0f451b99d 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -23,19 +23,16 @@
   enableRS3 ? false,
 }:
 let
-  cef = cef-binary.overrideAttrs (oldAttrs: {
+  cef = cef-binary.override {
     version = "126.2.18";
-    __intentionallyOverridingVersion = true; # `cef-binary` uses the overridden `srcHash` values in its source FOD
     gitRevision = "3647d39";
     chromiumVersion = "126.0.6478.183";
 
-    srcHash =
-      {
-        aarch64-linux = "sha256-Ni5aEbI+WuMnbT8gPWMONN5NkTySw7xJvnM6U44Njao=";
-        x86_64-linux = "sha256-YwND4zsndvmygJxwmrCvaFuxjJO704b6aDVSJqpEOKc=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-  });
+    srcHashes = {
+      aarch64-linux = "sha256-Ni5aEbI+WuMnbT8gPWMONN5NkTySw7xJvnM6U44Njao=";
+      x86_64-linux = "sha256-YwND4zsndvmygJxwmrCvaFuxjJO704b6aDVSJqpEOKc=";
+    };
+  };
 in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 060e935cfe88..35bb0309cdaf 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -1,15 +1,118 @@
 {
-  libcef,
+  lib,
+  stdenv,
+  fetchurl,
+  glib,
+  nss,
+  nspr,
+  atk,
+  at-spi2-atk,
+  libdrm,
+  expat,
+  libxkbcommon,
+  libgbm,
+  gtk3,
+  pango,
+  cairo,
+  alsa-lib,
+  dbus,
+  at-spi2-core,
+  cups,
+  libGL,
+  udev,
+  systemdLibs,
+  xorg,
+  version ? "141.0.7",
+  gitRevision ? "a5714cc",
+  chromiumVersion ? "141.0.7390.108",
+  buildType ? "Release",
+  srcHashes ? {
+    aarch64-linux = "sha256-2A0hVzUVMBemhjnFE/CrKs4CU96Qkxy8S/SieaEJjwE=";
+    x86_64-linux = "sha256-tZzUxeXxbYP8YfIQLbiSyihPcjZM9cd2Ad8gGCSvdGk=";
+  },
 }:
 
-libcef.overrideAttrs (oldAttrs: {
+let
+  gl_rpath = lib.makeLibraryPath [ stdenv.cc.cc ];
+
+  rpath = lib.makeLibraryPath [
+    glib
+    nss
+    nspr
+    atk
+    at-spi2-atk
+    libdrm
+    expat
+    libxkbcommon
+    libgbm
+    gtk3
+    pango
+    cairo
+    alsa-lib
+    dbus
+    at-spi2-core
+    cups
+    libGL
+    udev
+    systemdLibs
+    xorg.libxcb
+    xorg.libX11
+    xorg.libXcomposite
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXrandr
+    xorg.libxshmfence
+  ];
+
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation {
   pname = "cef-binary";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://cef-builds.spotifycdn.com/cef_binary_${version}+g${gitRevision}+chromium-${chromiumVersion}_${
+      selectSystem {
+        aarch64-linux = "linuxarm64";
+        x86_64-linux = "linux64";
+      }
+    }_minimal.tar.bz2";
+    hash = selectSystem srcHashes;
+  };
+
+  dontStrip = true;
+
+  dontPatchELF = true;
 
   installPhase = ''
     runHook preInstall
 
-    cp -r .. $out
+    sed 's/-O0/-O2/' -i cmake/cef_variables.cmake
+    patchelf --set-rpath "${rpath}" --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ${buildType}/chrome-sandbox
+    patchelf --add-needed libudev.so --set-rpath "${rpath}" ${buildType}/libcef.so
+    patchelf --set-rpath "${gl_rpath}" ${buildType}/libEGL.so
+    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ${buildType}/libGLESv2.so
+    patchelf --set-rpath "${gl_rpath}" ${buildType}/libvk_swiftshader.so
+    patchelf --set-rpath "${gl_rpath}" ${buildType}/libvulkan.so.1
+    cp --recursive . $out
 
     runHook postInstall
   '';
-})
+
+  passthru = {
+    inherit buildType;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Simple framework for embedding Chromium-based browsers in other applications";
+    homepage = "https://cef-builds.spotifycdn.com/index.html";
+    maintainers = with lib.maintainers; [ puffnfresh ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.bsd3;
+    platforms = builtins.attrNames srcHashes;
+  };
+}
diff --git a/pkgs/by-name/ce/cef-binary/update.sh b/pkgs/by-name/ce/cef-binary/update.sh
new file mode 100755
index 000000000000..2aa4e0155d60
--- /dev/null
+++ b/pkgs/by-name/ce/cef-binary/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq common-updater-scripts
+
+set -euo pipefail
+
+current_version=$(nix-instantiate --eval -E "with import ./. {}; cef-binary or (lib.getVersion cef-binary)" | tr -d '"')
+
+ROOT="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
+
+version_json=$(curl --silent https://cef-builds.spotifycdn.com/index.json | jq '[.linux64.versions[] | select (.channel == "stable")][0]')
+cef_version=$(echo "$version_json" | jq -r '.cef_version' | cut -d'+' -f1)
+git_revision=$(echo "$version_json" | jq -r '.cef_version' | cut -d'+' -f2 | cut -c 2-)
+chromium_version=$(echo "$version_json" | jq -r '.chromium_version')
+
+echo "Latest  version: $cef_version"
+echo "Current version: $current_version"
+
+if [[ "$cef_version" == "$current_version" ]]; then
+    echo "Package is up-to-date"
+    exit 0
+fi
+
+update_nix_value() {
+    local key="$1"
+    local value="${2:-}"
+    sed -i "s|$key ? \".*\"|$key ? \"$value\"|" $ROOT/package.nix
+}
+
+update_nix_value version "$cef_version"
+update_nix_value gitRevision "$git_revision"
+update_nix_value chromiumVersion "$chromium_version"
+
+declare -a platforms=(
+    "x86_64-linux 64"
+    "aarch64-linux arm64"
+)
+
+for platform in "${platforms[@]}"; do
+    read -r system arch <<< "$platform"
+    url="https://cef-builds.spotifycdn.com/cef_binary_${cef_version}+g${git_revision}+chromium-${chromium_version}_linux${arch}_minimal.tar.bz2"
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")
+    update-source-version cef-binary "$cef_version" "$hash" --system="$system" --ignore-same-version
+done
diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 7c4c2e924119..f68566c65e9a 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -38,19 +38,16 @@
 }:
 
 let
-  cef = cef-binary.overrideAttrs (oldAttrs: {
+  cef = cef-binary.override {
     version = "135.0.17"; # follow upstream. https://github.com/Almamu/linux-wallpaperengine/blob/b39f12757908eda9f4c1039613b914606568bb84/CMakeLists.txt#L47
-    __intentionallyOverridingVersion = true; # `cef-binary` uses the overridden `srcHash` values in its source FOD
     gitRevision = "cbc1c5b";
     chromiumVersion = "135.0.7049.52";
 
-    srcHash =
-      {
-        aarch64-linux = "sha256-LK5JvtcmuwCavK7LnWmMF2UDpM5iIZOmsuZS/t9koDs=";
-        x86_64-linux = "sha256-JKwZgOYr57GuosM31r1Lx3DczYs35HxtuUs5fxPsTcY=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-  });
+    srcHashes = {
+      aarch64-linux = "sha256-LK5JvtcmuwCavK7LnWmMF2UDpM5iIZOmsuZS/t9koDs=";
+      x86_64-linux = "sha256-JKwZgOYr57GuosM31r1Lx3DczYs35HxtuUs5fxPsTcY=";
+    };
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "linux-wallpaperengine";
@@ -102,7 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=${cef.buildType}"
     "-DCEF_ROOT=${cef}"
     "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/share/linux-wallpaperengine"
   ];
diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 516dd447affc..e0154b3bcae9 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -1,7 +1,6 @@
 {
   fetchFromGitHub,
   fetchurl,
-  fetchzip,
   stdenv,
   cmake,
   python3,
@@ -16,66 +15,16 @@
 
   debugBuild ? false,
 
-  glib,
   nss,
   nspr,
-  atk,
-  at-spi2-atk,
-  libdrm,
-  libGL,
-  expat,
-  libxcb,
-  libxkbcommon,
   libX11,
-  libXcomposite,
   libXdamage,
-  libXext,
-  libXfixes,
-  libXrandr,
-  libgbm,
-  gtk3,
-  pango,
-  cairo,
-  alsa-lib,
-  dbus,
-  at-spi2-core,
-  cups,
-  libxshmfence,
-  udev,
   boost,
   thrift,
+  cef-binary,
 }:
 
 let
-  rpath = lib.makeLibraryPath [
-    glib
-    nss
-    nspr
-    atk
-    at-spi2-atk
-    libdrm
-    libGL
-    expat
-    libxcb
-    libxkbcommon
-    libX11
-    libXcomposite
-    libXdamage
-    libXext
-    libXfixes
-    libXrandr
-    libgbm
-    gtk3
-    pango
-    cairo
-    alsa-lib
-    dbus
-    at-spi2-core
-    cups
-    libxshmfence
-    udev
-  ];
-
   buildType = if debugBuild then "Debug" else "Release";
   platform =
     {
@@ -99,6 +48,19 @@ let
     .${platform};
   inherit (arches) depsArch projectArch targetArch;
 
+  # `cef_binary_${CEF_VERSION}_linux64_minimal`, where CEF_VERSION is from $src/CMakeLists.txt
+  cef-name = "cef_binary_137.0.17+gf354b0e+chromium-137.0.7151.104_${platform}_minimal";
+
+  cef-bin = cef-binary.override {
+    version = "137.0.17"; # follow upstream. https://github.com/Almamu/linux-wallpaperengine/blob/b39f12757908eda9f4c1039613b914606568bb84/CMakeLists.txt#L47
+    gitRevision = "f354b0e";
+    chromiumVersion = "137.0.7151.104";
+    srcHashes = {
+      aarch64-linux = "sha256-C9P4+TpzjyMD5z2qLbzubbrIr66usFjRx7QqiAxI2D8=";
+      x86_64-linux = "sha256-iDC3a/YN0NqjX/b2waKvUAZCaR0lkLmUPqBJphE037Q=";
+    };
+  };
+
   thrift20 = thrift.overrideAttrs (old: {
     version = "0.20.0";
 
@@ -149,22 +111,7 @@ stdenv.mkDerivation rec {
     inherit rev;
     hash = "sha256-BHmGEhfkrUWDfrUFR8d5AgIq8qkAr+blX9n7ZVg8mtc=";
   };
-  cef-bin =
-    let
-      # `cef_binary_${CEF_VERSION}_linux64_minimal`, where CEF_VERSION is from $src/CMakeLists.txt
-      name = "cef_binary_137.0.17+gf354b0e+chromium-137.0.7151.104_${platform}_minimal";
-      hash =
-        {
-          "linuxarm64" = "sha256-QKkJwLtYS3o7lf4T31jIww2LGuAJT3sNTeI3Jq0VEYQ=";
-          "linux64" = "sha256-qE5SOi0/6dPsewyemarTbWG9MbWCQUlng8TgqU+4Tak=";
-        }
-        .${platform};
-      urlName = builtins.replaceStrings [ "+" ] [ "%2B" ] name;
-    in
-    fetchzip {
-      url = "https://cef-builds.spotifycdn.com/${urlName}.tar.bz2";
-      inherit name hash;
-    };
+
   # Find the hash in tools/buildtools/linux64/clang-format.sha1
   clang-fmt = fetchurl {
     url = "https://storage.googleapis.com/chromium-clang-format/dd736afb28430c9782750fc0fd5f0ed497399263";
@@ -176,12 +123,8 @@ stdenv.mkDerivation rec {
 
     patchShebangs .
 
-    cp -r ${cef-bin} third_party/cef/${cef-bin.name}
-    chmod +w -R third_party/cef/${cef-bin.name}
-    patchelf third_party/cef/${cef-bin.name}/${buildType}/libcef.so --set-rpath "${rpath}" --add-needed libudev.so
-    patchelf third_party/cef/${cef-bin.name}/${buildType}/libGLESv2.so --set-rpath "${rpath}" --add-needed libGL.so.1
-    patchelf third_party/cef/${cef-bin.name}/${buildType}/chrome-sandbox --set-interpreter $(cat $NIX_BINTOOLS/nix-support/dynamic-linker)
-    sed 's/-O0/-O2/' -i third_party/cef/${cef-bin.name}/cmake/cef_variables.cmake
+    cp -r ${cef-bin} third_party/cef/${cef-name}
+    chmod +w -R third_party/cef/${cef-name}
 
     sed \
       -e 's|os.path.isdir(os.path.join(path, \x27.git\x27))|True|' \
diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
deleted file mode 100644
index 51033edff513..000000000000
--- a/pkgs/development/libraries/libcef/default.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  glib,
-  nss,
-  nspr,
-  atk,
-  at-spi2-atk,
-  libdrm,
-  expat,
-  libxcb,
-  libxkbcommon,
-  libX11,
-  libXcomposite,
-  libXdamage,
-  libXext,
-  libXfixes,
-  libXrandr,
-  libgbm,
-  gtk3,
-  pango,
-  cairo,
-  alsa-lib,
-  dbus,
-  at-spi2-core,
-  cups,
-  libxshmfence,
-  libGL,
-  udev,
-  systemd,
-  obs-studio,
-  xorg,
-}:
-
-let
-  gl_rpath = lib.makeLibraryPath [ stdenv.cc.cc ];
-
-  rpath = lib.makeLibraryPath [
-    glib
-    nss
-    nspr
-    atk
-    at-spi2-atk
-    libdrm
-    expat
-    libxcb
-    libxkbcommon
-    libX11
-    libXcomposite
-    libXdamage
-    libXext
-    libXfixes
-    libXrandr
-    libgbm
-    gtk3
-    pango
-    cairo
-    alsa-lib
-    dbus
-    at-spi2-core
-    cups
-    libxshmfence
-    libGL
-    udev
-    systemd
-    xorg.libxcb
-    xorg.libX11
-    xorg.libXcomposite
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXrandr
-    xorg.libxshmfence
-  ];
-
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
-
-  platformInfo = selectSystem {
-    aarch64-linux = {
-      platformStr = "linuxarm64";
-      projectArch = "arm64";
-    };
-    x86_64-linux = {
-      platformStr = "linux64";
-      projectArch = "x86_64";
-    };
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libcef";
-  version = "141.0.7";
-  gitRevision = "a5714cc";
-  chromiumVersion = "141.0.7390.108";
-  buildType = "Release";
-
-  srcHash = selectSystem {
-    aarch64-linux = "sha256-2A0hVzUVMBemhjnFE/CrKs4CU96Qkxy8S/SieaEJjwE=";
-    x86_64-linux = "sha256-tZzUxeXxbYP8YfIQLbiSyihPcjZM9cd2Ad8gGCSvdGk=";
-  };
-
-  src = fetchurl {
-    url = "https://cef-builds.spotifycdn.com/cef_binary_${finalAttrs.version}+g${finalAttrs.gitRevision}+chromium-${finalAttrs.chromiumVersion}_${platformInfo.platformStr}_minimal.tar.bz2";
-    hash = finalAttrs.srcHash;
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = [ "-DPROJECT_ARCH=${platformInfo.projectArch}" ];
-
-  makeFlags = [ "libcef_dll_wrapper" ];
-
-  dontStrip = true;
-
-  dontPatchELF = true;
-
-  preInstall = ''
-    patchelf --set-rpath "${rpath}" --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" ../${finalAttrs.buildType}/chrome-sandbox
-    patchelf --add-needed libudev.so --set-rpath "${rpath}" ../${finalAttrs.buildType}/libcef.so
-    patchelf --set-rpath "${gl_rpath}" ../${finalAttrs.buildType}/libEGL.so
-    patchelf --add-needed libGL.so.1 --set-rpath "${gl_rpath}" ../${finalAttrs.buildType}/libGLESv2.so
-    patchelf --set-rpath "${gl_rpath}" ../${finalAttrs.buildType}/libvk_swiftshader.so
-    patchelf --set-rpath "${gl_rpath}" ../${finalAttrs.buildType}/libvulkan.so.1
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib/ $out/share/cef/ $out/libexec/cef/
-    cp libcef_dll_wrapper/libcef_dll_wrapper.a $out/lib/
-    cp ../${finalAttrs.buildType}/libcef.so $out/lib/
-    cp ../${finalAttrs.buildType}/libEGL.so $out/lib/
-    cp ../${finalAttrs.buildType}/libGLESv2.so $out/lib/
-    cp ../${finalAttrs.buildType}/libvk_swiftshader.so $out/lib/
-    cp ../${finalAttrs.buildType}/libvulkan.so.1 $out/lib/
-    cp ../${finalAttrs.buildType}/chrome-sandbox $out/libexec/cef/
-    cp ../${finalAttrs.buildType}/*.bin ../${finalAttrs.buildType}/*.json $out/share/cef/
-    cp -r ../Resources/* $out/share/cef/
-    cp -r ../include $out/
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests = {
-      inherit obs-studio; # frequently breaks on CEF updates
-    };
-  };
-
-  meta = {
-    description = "Simple framework for embedding Chromium-based browsers in other applications";
-    homepage = "https://cef-builds.spotifycdn.com/index.html";
-    maintainers = with lib.maintainers; [ puffnfresh ];
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode
-    ];
-    license = lib.licenses.bsd3;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-})
diff --git a/pkgs/development/libraries/libcef/update.sh b/pkgs/development/libraries/libcef/update.sh
deleted file mode 100755
index 556337c5333d..000000000000
--- a/pkgs/development/libraries/libcef/update.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq common-updater-scripts
-
-set -euo pipefail
-
-current_version=$(nix-instantiate --eval -E "with import ./. {}; libcef.version or (lib.getVersion libcef)" | tr -d '"')
-
-ROOT="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"
-
-version_json=$(curl --silent https://cef-builds.spotifycdn.com/index.json | jq '[.linux64.versions[] | select (.channel == "stable")][0]')
-cef_version=$(echo "$version_json" | jq -r '.cef_version' | cut -d'+' -f1)
-git_revision=$(echo "$version_json" | jq -r '.cef_version' | cut -d'+' -f2 | cut -c 2-)
-chromium_version=$(echo "$version_json" | jq -r '.chromium_version')
-
-echo "Latest  version: $cef_version"
-echo "Current version: $current_version"
-
-if [[ "$cef_version" == "$current_version" ]]; then
-    echo "Package is up-to-date"
-    exit 0
-fi
-
-update_nix_value() {
-    local key="$1"
-    local value="${2:-}"
-    sed -i "s|$key = \".*\"|$key = \"$value\"|" $ROOT/default.nix
-}
-
-update_nix_value version "$cef_version"
-update_nix_value gitRevision "$git_revision"
-update_nix_value chromiumVersion "$chromium_version"
-
-declare -a platforms=(
-    "x86_64-linux 64"
-    "aarch64-linux arm64"
-)
-
-for platform in "${platforms[@]}"; do
-    read -r system arch <<< "$platform"
-    url="https://cef-builds.spotifycdn.com/cef_binary_${cef_version}+g${git_revision}+chromium-${chromium_version}_linux${arch}_minimal.tar.bz2"
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")
-    update-source-version libcef "$cef_version" "$hash" --system="$system" --ignore-same-version
-done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b4bfc2093dee..790834411528 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -782,6 +782,7 @@ mapAliases {
   libbencodetools = throw "'libbencodetools' has been renamed to/replaced by 'bencodetools'"; # Converted to throw 2025-10-27
   libbpf_1 = throw "'libbpf_1' has been renamed to/replaced by 'libbpf'"; # Converted to throw 2025-10-27
   libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
+  libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbf01694873f..60f9b3ce6973 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7694,8 +7694,6 @@ with pkgs;
 
   libcec_platform = callPackage ../development/libraries/libcec/platform.nix { };
 
-  libcef = callPackage ../development/libraries/libcef { };
-
   libcdr = callPackage ../development/libraries/libcdr { lcms = lcms2; };
 
   libchamplain_libsoup3 = libchamplain.override { withLibsoup3 = true; };
