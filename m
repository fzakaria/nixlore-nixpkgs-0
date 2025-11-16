From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nwjs: migrate to by-name
Date: Sun, 16 Nov 2025 14:36:13 +0000
Message-ID: <462257.patch.443e02dab102@nixpkgs.nixlore.dev>
In-Reply-To: <462257@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257/commits/443e02dab102fa9815f6370e9fc68f7d52ff9921
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix        | 179 ++++++++++++++++++++++++
 pkgs/development/tools/nwjs/default.nix | 179 ------------------------
 pkgs/top-level/all-packages.nix         |   2 -
 3 files changed, 179 insertions(+), 181 deletions(-)
 create mode 100644 pkgs/by-name/nw/nwjs/package.nix
 delete mode 100644 pkgs/development/tools/nwjs/default.nix

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
new file mode 100644
index 000000000000..838488ee21c7
--- /dev/null
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -0,0 +1,179 @@
+{
+  alsa-lib,
+  at-spi2-core,
+  atk,
+  autoPatchelfHook,
+  buildEnv,
+  buildPackages,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fetchurl,
+  ffmpeg,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  lib,
+  libcap,
+  libdrm,
+  libGL,
+  libnotify,
+  libuuid,
+  libxcb,
+  libxkbcommon,
+  makeWrapper,
+  libgbm,
+  nspr,
+  nss,
+  pango,
+  sdk ? false,
+  sqlite,
+  stdenv,
+  systemd,
+  udev,
+  libxtst,
+  libxscrnsaver,
+  libxrender,
+  libxrandr,
+  libxi,
+  libxfixes,
+  libxext,
+  libxdamage,
+  libxcursor,
+  libxcomposite,
+  libx11,
+  libxshmfence,
+}:
+
+let
+  bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
+
+  nwEnv = buildEnv {
+    name = "nwjs-env";
+    paths = [
+      alsa-lib
+      at-spi2-core
+      atk
+      cairo
+      cups
+      dbus
+      expat
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gtk3
+      libcap
+      libdrm
+      libGL
+      libnotify
+      libxkbcommon
+      libgbm
+      nspr
+      nss
+      pango
+      libx11
+      libxscrnsaver
+      libxcomposite
+      libxcursor
+      libxdamage
+      libxext
+      libxfixes
+      libxi
+      libxrandr
+      libxrender
+      libxtst
+      libxshmfence
+      # libnw-specific (not chromium dependencies)
+      ffmpeg
+      libxcb
+      # chromium runtime deps (dlopen’d)
+      libuuid
+      sqlite
+      udev
+    ];
+
+    extraOutputsToInstall = [
+      "lib"
+      "out"
+    ];
+  };
+
+  version = "0.102.1";
+in
+stdenv.mkDerivation {
+  pname = "nwjs";
+  inherit version;
+
+  src =
+    let
+      flavor = if sdk then "sdk-" else "";
+    in
+    fetchurl {
+      url = "https://dl.nwjs.io/v${version}/nwjs-${flavor}v${version}-linux-${bits}.tar.gz";
+      # TODO: Write an update script to update all 4 hashes.
+      # nixpkgs-update: no auto update
+      hash =
+        {
+          "sdk-ia32" = "sha256-uzDbEq2vNC+fm95Co3lnQX7mrUXsIDWFoa0osWCn3EM=";
+          "sdk-x64" = "sha256-jWw5kXYGxu7oen8fK2Q58QPhiBRC6H2ibGXkeUFW2pI=";
+          "ia32" = "sha256-oODdSKNlOPSLD9vAqRwYcAgH6mumyOB5Fp6G9ifSgok=";
+          "x64" = "sha256-WhHV+xj2ngEz+i1ipBhwZD9b0EF/hdi8gMBZw5qYRGA=";
+        }
+        ."${flavor + bits}";
+    };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
+    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
+    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+  ];
+
+  buildInputs = [ nwEnv ];
+  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [
+    nwEnv
+    stdenv.cc.libc
+    stdenv.cc.cc
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    )
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/nwjs
+    cp -R * $out/share/nwjs
+    find $out/share/nwjs
+
+    ln -s ${lib.getLib systemd}/lib/libudev.so $out/share/nwjs/libudev.so.0
+
+    mkdir -p $out/bin
+    ln -s $out/share/nwjs/nw $out/bin
+
+    mkdir $out/lib
+    ln -s $out/share/nwjs/lib/libnw.so $out/lib/libnw.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "App runtime based on Chromium and node.js";
+    homepage = "https://nwjs.io/";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.mikaelfangel ];
+    mainProgram = "nw";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
deleted file mode 100644
index 838488ee21c7..000000000000
--- a/pkgs/development/tools/nwjs/default.nix
+++ /dev/null
@@ -1,179 +0,0 @@
-{
-  alsa-lib,
-  at-spi2-core,
-  atk,
-  autoPatchelfHook,
-  buildEnv,
-  buildPackages,
-  cairo,
-  cups,
-  dbus,
-  expat,
-  fetchurl,
-  ffmpeg,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  lib,
-  libcap,
-  libdrm,
-  libGL,
-  libnotify,
-  libuuid,
-  libxcb,
-  libxkbcommon,
-  makeWrapper,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  sdk ? false,
-  sqlite,
-  stdenv,
-  systemd,
-  udev,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxshmfence,
-}:
-
-let
-  bits = if stdenv.hostPlatform.is64bit then "x64" else "ia32";
-
-  nwEnv = buildEnv {
-    name = "nwjs-env";
-    paths = [
-      alsa-lib
-      at-spi2-core
-      atk
-      cairo
-      cups
-      dbus
-      expat
-      fontconfig
-      freetype
-      gdk-pixbuf
-      glib
-      gtk3
-      libcap
-      libdrm
-      libGL
-      libnotify
-      libxkbcommon
-      libgbm
-      nspr
-      nss
-      pango
-      libx11
-      libxscrnsaver
-      libxcomposite
-      libxcursor
-      libxdamage
-      libxext
-      libxfixes
-      libxi
-      libxrandr
-      libxrender
-      libxtst
-      libxshmfence
-      # libnw-specific (not chromium dependencies)
-      ffmpeg
-      libxcb
-      # chromium runtime deps (dlopen’d)
-      libuuid
-      sqlite
-      udev
-    ];
-
-    extraOutputsToInstall = [
-      "lib"
-      "out"
-    ];
-  };
-
-  version = "0.102.1";
-in
-stdenv.mkDerivation {
-  pname = "nwjs";
-  inherit version;
-
-  src =
-    let
-      flavor = if sdk then "sdk-" else "";
-    in
-    fetchurl {
-      url = "https://dl.nwjs.io/v${version}/nwjs-${flavor}v${version}-linux-${bits}.tar.gz";
-      # TODO: Write an update script to update all 4 hashes.
-      # nixpkgs-update: no auto update
-      hash =
-        {
-          "sdk-ia32" = "sha256-uzDbEq2vNC+fm95Co3lnQX7mrUXsIDWFoa0osWCn3EM=";
-          "sdk-x64" = "sha256-jWw5kXYGxu7oen8fK2Q58QPhiBRC6H2ibGXkeUFW2pI=";
-          "ia32" = "sha256-oODdSKNlOPSLD9vAqRwYcAgH6mumyOB5Fp6G9ifSgok=";
-          "x64" = "sha256-WhHV+xj2ngEz+i1ipBhwZD9b0EF/hdi8gMBZw5qYRGA=";
-        }
-        ."${flavor + bits}";
-    };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
-    # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
-    (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
-  ];
-
-  buildInputs = [ nwEnv ];
-  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [
-    nwEnv
-    stdenv.cc.libc
-    stdenv.cc.cc
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    )
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/nwjs
-    cp -R * $out/share/nwjs
-    find $out/share/nwjs
-
-    ln -s ${lib.getLib systemd}/lib/libudev.so $out/share/nwjs/libudev.so.0
-
-    mkdir -p $out/bin
-    ln -s $out/share/nwjs/nw $out/bin
-
-    mkdir $out/lib
-    ln -s $out/share/nwjs/lib/libnw.so $out/lib/libnw.so
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "App runtime based on Chromium and node.js";
-    homepage = "https://nwjs.io/";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = [ lib.maintainers.mikaelfangel ];
-    mainProgram = "nw";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f1d8a0ce349..b65ae7a260fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5731,8 +5731,6 @@ with pkgs;
     _7zz = _7zz-rar;
   };
 
-  nwjs = callPackage ../development/tools/nwjs { };
-
   nwjs-sdk = callPackage ../development/tools/nwjs {
     sdk = true;
   };
