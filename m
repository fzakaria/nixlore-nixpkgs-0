From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] displaylink: migrate to by-name
Date: Tue, 03 Nov 2026 01:36:41 +0000
Message-ID: <582506.patch.69d17f6bbd29@nixpkgs.nixlore.dev>
In-Reply-To: <582506@nixpkgs.nixlore.dev>
References: <582506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582506/commits/69d17f6bbd296e99cc2678b26c51893bab79e2ba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/displaylink/99-displaylink.rules       |   1 +
 pkgs/by-name/di/displaylink/package.nix       | 106 ++++++++++++++++++
 .../linux/displaylink/99-displaylink.rules    |   1 -
 .../os-specific/linux/displaylink/default.nix | 106 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 107 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/di/displaylink/99-displaylink.rules
 create mode 100644 pkgs/by-name/di/displaylink/package.nix
 delete mode 100644 pkgs/os-specific/linux/displaylink/99-displaylink.rules
 delete mode 100644 pkgs/os-specific/linux/displaylink/default.nix

diff --git a/pkgs/by-name/di/displaylink/99-displaylink.rules b/pkgs/by-name/di/displaylink/99-displaylink.rules
new file mode 100644
index 000000000000..ceeb658a415a
--- /dev/null
+++ b/pkgs/by-name/di/displaylink/99-displaylink.rules
@@ -0,0 +1 @@
+ACTION=="add", SUBSYSTEM=="usb", DRIVERS=="usb", ATTRS{idVendor}=="17e9", ATTR{bInterfaceClass}=="ff", ATTR{bInterfaceProtocol}=="03", TAG+="systemd", ENV{SYSTEMD_WANTS}="dlm.service"
diff --git a/pkgs/by-name/di/displaylink/package.nix b/pkgs/by-name/di/displaylink/package.nix
new file mode 100644
index 000000000000..4dcc519762fd
--- /dev/null
+++ b/pkgs/by-name/di/displaylink/package.nix
@@ -0,0 +1,106 @@
+{
+  stdenv,
+  lib,
+  unzip,
+  util-linux,
+  libusb1,
+  linuxPackages,
+  makeBinaryWrapper,
+  requireFile,
+}:
+
+let
+  bins =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "x64-ubuntu-1604"
+    else if stdenv.hostPlatform.system == "i686-linux" then
+      "x86-ubuntu-1604"
+    else if stdenv.hostPlatform.system == "aarch64-linux" then
+      "aarch64-linux-gnu"
+    else
+      throw "Unsupported architecture";
+  libPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    util-linux
+    libusb1
+    linuxPackages.evdi
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "displaylink";
+  version = "6.3.0-48";
+
+  src = requireFile rec {
+    name = "displaylink-630.zip";
+    hash = "sha256-cmmFbHUnBgxRMhXOG1o2/vB02Oicq4m8qxPfNCrM4Jg=";
+    message = ''
+      In order to install the DisplayLink drivers, you must first
+      comply with DisplayLink's EULA and download the binaries and
+      sources from here:
+
+      https://www.synaptics.com/products/displaylink-usb-graphics-software-ubuntu-63
+
+      Once you have downloaded the file, please use the following
+      commands and re-run the installation:
+
+      mv $PWD/"DisplayLink USB Graphics Software for Ubuntu6.3-EXE.zip" $PWD/${name}
+      nix-prefetch-url file://$PWD/${name}
+
+      Alternatively, you can use the following command to download the
+      file directly:
+
+      nix-prefetch-url --name ${name} https://www.synaptics.com/sites/default/files/exe_files/2026-06/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.3-EXE.zip
+    '';
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    unzip
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    unzip $src
+    chmod +x displaylink-driver-${finalAttrs.version}.run
+    ./displaylink-driver-${finalAttrs.version}.run --target . --noexec --nodiskspace
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/lib/displaylink *.spkg
+    install -Dm755 ${bins}/DisplayLinkManager $out/bin/DisplayLinkManager
+    mkdir -p $out/lib/udev/rules.d $out/share
+    cp ${./99-displaylink.rules} $out/lib/udev/rules.d/99-displaylink.rules
+    patchelf \
+      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
+      --set-rpath ${libPath} \
+      $out/bin/DisplayLinkManager
+    wrapProgram $out/bin/DisplayLinkManager \
+      --chdir "$out/lib/displaylink"
+
+    # We introduce a dependency on the source file so that it need not be redownloaded everytime
+    echo $src >> "$out/share/workspace_dependencies.pin"
+
+    runHook postInstall
+  '';
+
+  dontStrip = true;
+  dontPatchELF = true;
+
+  meta = {
+    description = "DL-7xxx, DL-6xxx, DL-5xxx, DL-41xx and DL-3x00 Driver for Linux";
+    homepage = "https://www.displaylink.com/";
+    hydraPlatforms = [ ];
+    license = lib.licenses.unfree;
+    mainProgram = "DisplayLinkManager";
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/os-specific/linux/displaylink/99-displaylink.rules b/pkgs/os-specific/linux/displaylink/99-displaylink.rules
deleted file mode 100644
index ceeb658a415a..000000000000
--- a/pkgs/os-specific/linux/displaylink/99-displaylink.rules
+++ /dev/null
@@ -1 +0,0 @@
-ACTION=="add", SUBSYSTEM=="usb", DRIVERS=="usb", ATTRS{idVendor}=="17e9", ATTR{bInterfaceClass}=="ff", ATTR{bInterfaceProtocol}=="03", TAG+="systemd", ENV{SYSTEMD_WANTS}="dlm.service"
diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
deleted file mode 100644
index 7334330eb0db..000000000000
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  stdenv,
-  lib,
-  unzip,
-  util-linux,
-  libusb1,
-  evdi,
-  makeBinaryWrapper,
-  requireFile,
-}:
-
-let
-  bins =
-    if stdenv.hostPlatform.system == "x86_64-linux" then
-      "x64-ubuntu-1604"
-    else if stdenv.hostPlatform.system == "i686-linux" then
-      "x86-ubuntu-1604"
-    else if stdenv.hostPlatform.system == "aarch64-linux" then
-      "aarch64-linux-gnu"
-    else
-      throw "Unsupported architecture";
-  libPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    util-linux
-    libusb1
-    evdi
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "displaylink";
-  version = "6.3.0-48";
-
-  src = requireFile rec {
-    name = "displaylink-630.zip";
-    hash = "sha256-cmmFbHUnBgxRMhXOG1o2/vB02Oicq4m8qxPfNCrM4Jg=";
-    message = ''
-      In order to install the DisplayLink drivers, you must first
-      comply with DisplayLink's EULA and download the binaries and
-      sources from here:
-
-      https://www.synaptics.com/products/displaylink-usb-graphics-software-ubuntu-63
-
-      Once you have downloaded the file, please use the following
-      commands and re-run the installation:
-
-      mv $PWD/"DisplayLink USB Graphics Software for Ubuntu6.3-EXE.zip" $PWD/${name}
-      nix-prefetch-url file://$PWD/${name}
-
-      Alternatively, you can use the following command to download the
-      file directly:
-
-      nix-prefetch-url --name ${name} https://www.synaptics.com/sites/default/files/exe_files/2026-06/DisplayLink%20USB%20Graphics%20Software%20for%20Ubuntu6.3-EXE.zip
-    '';
-  };
-
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    unzip
-  ];
-
-  unpackPhase = ''
-    runHook preUnpack
-    unzip $src
-    chmod +x displaylink-driver-${finalAttrs.version}.run
-    ./displaylink-driver-${finalAttrs.version}.run --target . --noexec --nodiskspace
-    runHook postUnpack
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dt $out/lib/displaylink *.spkg
-    install -Dm755 ${bins}/DisplayLinkManager $out/bin/DisplayLinkManager
-    mkdir -p $out/lib/udev/rules.d $out/share
-    cp ${./99-displaylink.rules} $out/lib/udev/rules.d/99-displaylink.rules
-    patchelf \
-      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
-      --set-rpath ${libPath} \
-      $out/bin/DisplayLinkManager
-    wrapProgram $out/bin/DisplayLinkManager \
-      --chdir "$out/lib/displaylink"
-
-    # We introduce a dependency on the source file so that it need not be redownloaded everytime
-    echo $src >> "$out/share/workspace_dependencies.pin"
-
-    runHook postInstall
-  '';
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  meta = {
-    description = "DL-7xxx, DL-6xxx, DL-5xxx, DL-41xx and DL-3x00 Driver for Linux";
-    homepage = "https://www.displaylink.com/";
-    hydraPlatforms = [ ];
-    license = lib.licenses.unfree;
-    mainProgram = "DisplayLinkManager";
-    maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-      "aarch64-linux"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 329ee8d43121..3f655b6973f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7361,10 +7361,6 @@ with pkgs;
   # `.override` clobbered. C.F. `llvmPackages` which does the same.
   darwin = callPackage ./darwin-packages.nix { };
 
-  displaylink = callPackage ../os-specific/linux/displaylink {
-    inherit (linuxPackages) evdi;
-  };
-
   dmraid = callPackage ../os-specific/linux/dmraid { lvm2 = lvm2_dmeventd; };
 
   libuuid = if stdenv.hostPlatform.isLinux then util-linuxMinimal else null;
