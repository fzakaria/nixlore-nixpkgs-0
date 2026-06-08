From: "humor-qeo" <humor_139@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ugee-s640-tablet-driver: init at 4.3.4
Date: Mon, 08 Jun 2026 11:38:44 +0000
Message-ID: <529487.patch.b73933d97b20@nixpkgs.nixlore.dev>
In-Reply-To: <529487@nixpkgs.nixlore.dev>
References: <529487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529487/commits/b73933d97b20024ac16785675d340d84e951ba86
X-GitHub-Login: humor-qeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ug/ugee-s640-tablet-driver/package.nix    | 123 ++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix

diff --git a/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix b/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix
new file mode 100644
index 000000000000..7c8c66c7b1d0
--- /dev/null
+++ b/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  libx11,
+  libxrandr,
+  libGL,
+  libgcc,
+  libusb1,
+  libxtst,
+  libxi,
+  libxinerama,
+  libz,
+  glib,
+  dbus,
+  libxext,
+  libsm,
+  libice,
+  libxcb,
+  fontconfig,
+  freetype,
+  libxrender,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ugee-s640-tablet-driver";
+  version = "4.3.4";
+
+  src = fetchzip {
+    url = "https://download.ugee.com.cn/upload/download/20241217/ugeeTablet-4.3.4-241031.tar.gz";
+    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-KCoDTnE7RhciCRVMnNXkTK0trkO5OsNNm29UWdnYD7E=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    libx11
+    libxrandr
+    libGL
+    libgcc
+    libusb1
+    libxtst
+    libxi
+    libxinerama
+    libz
+    glib
+    dbus
+    libxext
+    libsm
+    libice
+    libxcb
+    fontconfig
+    freetype
+    libxrender
+  ];
+
+  buildInputs = [
+  ];
+
+  installPhase = ''
+    AppDir=ugeeTablet
+
+    #Copy rule
+    sysRuleDir="/lib/udev/rules.d"
+    appRuleDir=./App$sysRuleDir
+    ruleName="ugee4-1.rules"
+
+    mkdir -p $out$sysRuleDir
+    cp $appRuleDir/$ruleName $out$sysRuleDir/$ruleName
+
+    #install app
+    sysAppDir="/usr/lib"
+    appAppDir=./App$sysAppDir/$AppDir
+
+    mkdir -p $out$sysAppDir
+    cp -rf $appAppDir $out$sysAppDir
+
+    ##install shortcut
+    #sysDesktopDir=/usr/share/applications
+    #sysAppIconDir=/usr/share/icons/hicolor/256x256/apps
+    #sysAutoStartDir=/etc/xdg/autostart
+
+    #appDesktopDir=./App$sysDesktopDir
+    #appAppIconDir=./App$sysAppIconDir
+    #appAutoStartDir=./App$sysAutoStartDir
+
+    #appDesktopName=ugeetablet.desktop
+    #appIconName=ugeetablet.png
+
+    #cp $appDesktoopDir/$appDesktopName $out$sysDesktopDir/$appDesktopName
+    #chmod +0555 $out$sysDesktopDir/$appDesktopName
+
+    #cp $appAppIconDir/$appIconName $out$sysAppIconDir/$appIconName
+    #chmod +0555 $out$sysAppIconDir/$appIconName
+
+    #Copy config files
+    chmod +0555 $out/usr/lib/ugeeTablet/ugeeTablet
+    chmod +0555 $out/usr/lib/ugeeTablet/ugeeTabletDriver.sh
+    chmod +0555 $out/usr/lib/ugeeTablet/ugeeTabletDriver
+    confPath="/usr/lib/ugeeTablet/conf"
+
+    chmod +0777 $out$confPath
+
+    chmod +0666 $out$confPath/Ugee_Tablet.xml
+    chmod +0666 $out$confPath/language.ini
+    chmod +0666 $out$confPath/name_config.ini
+    chmod +0666 $out/usr/lib/ugeeTablet/resource.rcc
+  '';
+
+  meta = {
+    homepage = "https://www.ugee.com.cn/download/125.html";
+    description = " Driver for ugee s640 drawing tablet. And if you are installing for the first time, please use it after restart.";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ ];
+  };
+  platforms = [
+    "x86_64-linux"
+  ];
+
+})
