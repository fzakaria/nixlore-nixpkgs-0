From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] segger-jlink: drop
Date: Thu, 02 Oct 2025 01:07:08 +0000
Message-ID: <447868.patch.1e6536e9d666@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868/commits/1e6536e9d666db99c63c0abe2c1d155e5f4a7a82
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../se/segger-jlink-headless/package.nix      | 150 +++++++++++
 .../se/segger-jlink-headless/source.nix       |  39 +++
 .../se/segger-jlink-headless/update.py        |  86 +++++++
 pkgs/by-name/se/segger-jlink/package.nix      | 235 ------------------
 pkgs/by-name/se/segger-jlink/qt4-bundled.nix  |  73 ------
 pkgs/by-name/se/segger-jlink/source.nix       |  39 ---
 pkgs/by-name/se/segger-jlink/update.py        |  86 -------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 276 insertions(+), 435 deletions(-)
 create mode 100644 pkgs/by-name/se/segger-jlink-headless/package.nix
 create mode 100644 pkgs/by-name/se/segger-jlink-headless/source.nix
 create mode 100755 pkgs/by-name/se/segger-jlink-headless/update.py
 delete mode 100644 pkgs/by-name/se/segger-jlink/package.nix
 delete mode 100644 pkgs/by-name/se/segger-jlink/qt4-bundled.nix
 delete mode 100644 pkgs/by-name/se/segger-jlink/source.nix
 delete mode 100755 pkgs/by-name/se/segger-jlink/update.py

diff --git a/pkgs/by-name/se/segger-jlink-headless/package.nix b/pkgs/by-name/se/segger-jlink-headless/package.nix
new file mode 100644
index 000000000000..7d7f70972aca
--- /dev/null
+++ b/pkgs/by-name/se/segger-jlink-headless/package.nix
@@ -0,0 +1,150 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  callPackage,
+  cpio,
+  gzip,
+  rsync,
+  xar,
+  udev,
+  config,
+  acceptLicense ? config.segger-jlink.acceptLicense or false,
+}:
+
+let
+  source = import ./source.nix;
+  supported = removeAttrs source [ "version" ];
+
+  platform = supported.${stdenv.system} or (throw "unsupported platform ${stdenv.system}");
+
+  inherit (source) version;
+
+  url = "https://www.segger.com/downloads/jlink/JLink_${platform.os}_V${version}_${platform.name}.${platform.ext}";
+
+  src =
+    assert
+      !acceptLicense
+      -> throw ''
+        Use of the "SEGGER JLink Software and Documentation pack" requires the
+        acceptance of the following licenses:
+
+          - SEGGER Downloads Terms of Use [1]
+          - SEGGER Software Licensing [2]
+
+        You can express acceptance by setting acceptLicense to true in your
+        configuration. Note that this is not a free license so it requires allowing
+        unfree licenses as well.
+
+        configuration.nix:
+          nixpkgs.config.allowUnfree = true;
+          nixpkgs.config.segger-jlink.acceptLicense = true;
+
+        config.nix:
+          allowUnfree = true;
+          segger-jlink.acceptLicense = true;
+
+        [1]: ${url}
+        [2]: https://www.segger.com/purchase/licensing/
+      '';
+    fetchurl {
+      inherit url;
+      inherit (platform) hash;
+      curlOpts = "--data accept_license_agreement=accepted";
+    };
+
+  buildAttrsLinux = {
+    # Udev is loaded late at runtime
+    appendRunpaths = [
+      "${udev}/lib"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/opt/SEGGER/JLink
+
+      # Install libraries
+      install -Dm444 libjlinkarm.so* -t $out/lib
+      for libr in $out/lib/libjlinkarm.*; do
+        ln -s $libr $out/opt/SEGGER/JLink
+      done
+
+      # Install udev rules
+      install -Dm444 99-jlink.rules -t $out/lib/udev/rules.d/
+
+      runHook postInstall
+    '';
+  };
+
+  buildAttrsDarwin = {
+    nativeBuildInputs = [
+      cpio
+      gzip # gunzip
+      rsync
+      xar
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      xar -xf $src
+
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      # segger package
+      mkdir JLINK
+      pushd JLINK
+      cat ../JLink.pkg/Payload | gunzip -dc | cpio -i
+      rsync -rtl ./Applications $out/
+      popd
+
+      # By default, the package unpacks a symlink to an absolute path:
+      # JLink -> /Applications/SEGGER/JLink_V824
+      # ... replace with a relative symlink to the package contents themselves.
+      ln -rsf $out/Applications/SEGGER/{JLink_V${version},JLink}
+
+      runHook postInstall
+    '';
+
+  };
+
+  buildAttrs =
+    if stdenv.isLinux then
+      buildAttrsLinux
+    else if stdenv.isDarwin then
+      buildAttrsDarwin
+    else
+      throw "platform not supported";
+
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  buildAttrs
+  // {
+    pname = "segger-jlink-headless";
+    inherit src version;
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    passthru.updateScript = ./update.py;
+
+    meta = {
+      description = "Non-GUI components of the J-Link Software Suite";
+      homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
+      changelog = "https://www.segger.com/downloads/jlink/ReleaseNotes_JLink.html";
+      license = lib.licenses.unfree;
+      platforms = lib.attrNames supported;
+      maintainers = with lib.maintainers; [
+        FlorianFranzen
+        h7x4
+        stargate01
+      ];
+    };
+  }
+)
diff --git a/pkgs/by-name/se/segger-jlink-headless/source.nix b/pkgs/by-name/se/segger-jlink-headless/source.nix
new file mode 100644
index 000000000000..07887df66dab
--- /dev/null
+++ b/pkgs/by-name/se/segger-jlink-headless/source.nix
@@ -0,0 +1,39 @@
+{
+  version = "874";
+  x86_64-linux = {
+    os = "Linux";
+    name = "x86_64";
+    ext = "tgz";
+    hash = "sha256-7Ny7G0DXhYTf6MYLmEUT7meYPNMrGLPDdvrVuYyETWA=";
+  };
+  i686-linux = {
+    os = "Linux";
+    name = "i386";
+    ext = "tgz";
+    hash = "sha256-pJ/2KSfoxvXMqAtlXbSXbxGh3zQec0zfZsEbdRw+CMU=";
+  };
+  aarch64-linux = {
+    os = "Linux";
+    name = "arm64";
+    ext = "tgz";
+    hash = "sha256-IgX30NgPAkQ4nsJRbVqTcW7y8XN8prmpG+/S0dpJriE=";
+  };
+  armv7l-linux = {
+    os = "Linux";
+    name = "arm";
+    ext = "tgz";
+    hash = "sha256-ZU4ibaO0Kg6/fVCthsV+scWdJuENcUHi187XN8OOdcw=";
+  };
+  aarch64-darwin = {
+    os = "MacOSX";
+    name = "arm64";
+    ext = "pkg";
+    hash = "sha256-wfK9cV2Ul3LGmqTwerS1+BR0BuhmCFZdXtWykwJqWCM=";
+  };
+  x86_64-darwin = {
+    os = "MacOSX";
+    name = "x86_64";
+    ext = "pkg";
+    hash = "sha256-4xgulHc4AtGr2CV1NIX02N0y75k5s9AXgX6jK6hXW9s=";
+  };
+}
diff --git a/pkgs/by-name/se/segger-jlink-headless/update.py b/pkgs/by-name/se/segger-jlink-headless/update.py
new file mode 100755
index 000000000000..35e8586beb67
--- /dev/null
+++ b/pkgs/by-name/se/segger-jlink-headless/update.py
@@ -0,0 +1,86 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 python3Packages.beautifulsoup4 python3Packages.requests
+
+import requests
+import subprocess
+
+from bs4 import BeautifulSoup
+from collections import namedtuple
+from pathlib import Path
+from tempfile import NamedTemporaryFile
+from textwrap import indent, dedent
+
+
+Arch = namedtuple('Architecture', ['os', 'name', 'ext'])
+ARCH_MAP = {
+    'x86_64-linux': Arch(os='Linux', name='x86_64', ext='tgz'),
+    'i686-linux': Arch(os='Linux', name='i386', ext='tgz'),
+    'aarch64-linux': Arch(os='Linux', name='arm64', ext='tgz'),
+    'armv7l-linux': Arch(os='Linux', name='arm', ext='tgz'),
+    'aarch64-darwin': Arch(os='MacOSX', name='arm64', ext='pkg'),
+    'x86_64-darwin': Arch(os='MacOSX', name='x86_64', ext='pkg'),
+}
+
+
+def find_latest_jlink_version() -> str:
+    try:
+        response = requests.get('https://www.segger.com/downloads/jlink/')
+        response.raise_for_status()
+    except requests.RequestException as e:
+        raise RuntimeError(f"Error fetching J-Link version: {e}")
+
+    soup = BeautifulSoup(response.text, 'html.parser')
+
+    jlink_download_tile = soup.find(lambda tag: tag.name == 'tbody' and "J-Link Software and Documentation pack" in tag.text)
+    version_select = jlink_download_tile.find('select')
+    version = next(o.text for o in version_select.find_all('option'))
+
+    if version is None:
+        raise RuntimeError("Could not find the J-Link version on the download page.")
+
+    return version.removeprefix('V').replace('.', '')
+
+
+def nar_hash(version: str, arch: Arch) -> str:
+    '''
+    Return the nar hash of 'version' for 'source'.
+    '''
+    url = f"https://www.segger.com/downloads/jlink/JLink_{arch.os}_V{version}_{arch.name}.{arch.ext}"
+    try:
+        response = requests.post(url, data={'accept_license_agreement': 'accepted'})
+        response.raise_for_status()
+    except requests.RequestException as e:
+        raise RuntimeError(f"Error downloading file from {url}: {e}")
+
+    with NamedTemporaryFile() as tmpfile:
+        tmpfile.write(response.content)
+        tmpfile.flush()
+        output = subprocess.check_output([
+            "nix",
+            "--extra-experimental-features", "nix-command",
+            "hash", "file", "--sri", tmpfile.name
+        ]).decode("utf8")
+
+    return output.strip()
+
+
+def update_source(version: str):
+    content = f'version = "{version}";\n'
+    for arch_nix, arch in ARCH_MAP.items():
+        nhash = nar_hash(version, arch)
+        content += dedent(f'''
+        {arch_nix} = {{
+          os = "{arch.os}";
+          name = "{arch.name}";
+          ext = "{arch.ext}";
+          hash = "{nhash}";
+        }};''').strip() + '\n'
+
+    content = '{\n' + indent(content, '  ') + '}\n'
+
+    with open(Path(__file__).parent / 'source.nix', 'w') as file:
+        file.write(content)
+
+
+if __name__ == '__main__':
+    update_source(find_latest_jlink_version())
diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
deleted file mode 100644
index 11f0aa1ebda9..000000000000
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ /dev/null
@@ -1,235 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  callPackage,
-  autoPatchelfHook,
-  cpio,
-  gzip,
-  makeWrapper,
-  rsync,
-  xar,
-  udev,
-  config,
-  acceptLicense ? config.segger-jlink.acceptLicense or false,
-  headless ? false,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-let
-  source = import ./source.nix;
-  supported = removeAttrs source [ "version" ];
-
-  platform = supported.${stdenv.system} or (throw "unsupported platform ${stdenv.system}");
-
-  inherit (source) version;
-
-  url = "https://www.segger.com/downloads/jlink/JLink_${platform.os}_V${version}_${platform.name}.${platform.ext}";
-
-  src =
-    assert
-      !acceptLicense
-      -> throw ''
-        Use of the "SEGGER JLink Software and Documentation pack" requires the
-        acceptance of the following licenses:
-
-          - SEGGER Downloads Terms of Use [1]
-          - SEGGER Software Licensing [2]
-
-        You can express acceptance by setting acceptLicense to true in your
-        configuration. Note that this is not a free license so it requires allowing
-        unfree licenses as well.
-
-        configuration.nix:
-          nixpkgs.config.allowUnfree = true;
-          nixpkgs.config.segger-jlink.acceptLicense = true;
-
-        config.nix:
-          allowUnfree = true;
-          segger-jlink.acceptLicense = true;
-
-        [1]: ${url}
-        [2]: https://www.segger.com/purchase/licensing/
-      '';
-    fetchurl {
-      inherit url;
-      inherit (platform) hash;
-      curlOpts = "--data accept_license_agreement=accepted";
-    };
-
-  qt4-bundled = callPackage ./qt4-bundled.nix { inherit src version; };
-
-  buildAttrsLinux = {
-    nativeBuildInputs = [
-      autoPatchelfHook
-    ]
-    ++ lib.optionals (!headless) [
-      copyDesktopItems
-    ];
-
-    buildInputs = lib.optionals (!headless) [
-      qt4-bundled
-    ];
-
-    # Udev is loaded late at runtime
-    appendRunpaths = [
-      "${udev}/lib"
-    ];
-
-    desktopItems = lib.optionals (!headless) (
-      map
-        (
-          entry:
-          (makeDesktopItem {
-            name = entry;
-            exec = entry;
-            icon = "applications-utilities";
-            desktopName = entry;
-            genericName = "SEGGER ${entry}";
-            categories = [ "Development" ];
-            type = "Application";
-            terminal = false;
-            startupNotify = false;
-          })
-        )
-        [
-          "JFlash"
-          "JFlashLite"
-          "JFlashSPI"
-          "JLinkConfig"
-          "JLinkGDBServer"
-          "JLinkLicenseManager"
-          "JLinkRTTViewer"
-          "JLinkRegistration"
-          "JLinkRemoteServer"
-          "JLinkSWOViewer"
-          "JLinkUSBWebServer"
-          "JMem"
-        ]
-    );
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/opt/SEGGER/JLink
-
-      ${lib.optionalString (!headless) ''
-        # Install binaries and runtime files into /opt/SEGGER/JLink
-        mv J* ETC GDBServer Firmwares $out/opt/SEGGER/JLink
-
-        # Link executables into /bin/
-        mkdir -p $out/bin
-        for binr in $out/opt/SEGGER/JLink/*Exe; do
-          binrlink=''${binr#"$out/opt/SEGGER/JLink/"}
-          ln -s $binr $out/bin/$binrlink
-          # Create additional symlinks without "Exe" suffix
-          binrlink=''${binrlink/%Exe}
-          ln -s $binr $out/bin/$binrlink
-        done
-
-        # Copy special alias symlinks
-        for slink in $(find $out/opt/SEGGER/JLink/. -type l); do
-          cp -P -n $slink $out/bin || true
-          rm $slink
-        done
-      ''}
-
-      # Install libraries
-      install -Dm444 libjlinkarm.so* -t $out/lib
-      for libr in $out/lib/libjlinkarm.*; do
-        ln -s $libr $out/opt/SEGGER/JLink
-      done
-
-      # Install docs and examples
-      mkdir -p $out/share
-      mv Doc $out/share/docs
-      mv Samples $out/share/examples
-
-      # Install udev rules
-      install -Dm444 99-jlink.rules -t $out/lib/udev/rules.d/
-
-      runHook postInstall
-    '';
-  };
-
-  buildAttrsDarwin = {
-    nativeBuildInputs = [
-      cpio
-      gzip # gunzip
-      makeWrapper
-      rsync
-      xar
-    ];
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      xar -xf $src
-
-      runHook postUnpack
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      # segger package
-      mkdir JLINK
-      pushd JLINK
-      cat ../JLink.pkg/Payload | gunzip -dc | cpio -i
-      rsync -rtl ./Applications $out/
-      popd
-
-      # By default, the package unpacks a symlink to an absolute path:
-      # JLink -> /Applications/SEGGER/JLink_V824
-      # ... replace with a relative symlink to the package contents themselves.
-      ln -rsf $out/Applications/SEGGER/{JLink_V${version},JLink}
-
-      # autoPatchelfHook is broken, manually wrap binaries before linking them into $out/bin
-      LDPATH=$out/Applications/SEGGER/JLink_V${version}
-      mkdir -p $out/bin
-      find $out -type f -executable ! -name "*.dylib" -print0 | while read -d $'\0' e; do
-        wrapProgram "$e" --set LD_LIBRARY_PATH $LDPATH --set DYLD_LIBRARY_PATH $LDPATH
-        ln -rs "$e" $out/bin/
-      done
-
-      runHook postInstall
-    '';
-
-  };
-
-  buildAttrs =
-    if stdenv.isLinux then
-      buildAttrsLinux
-    else if stdenv.isDarwin then
-      buildAttrsDarwin
-    else
-      throw "platform not supported";
-
-in
-stdenv.mkDerivation (
-  finalAttrs:
-  buildAttrs
-  // {
-    pname = "segger-jlink";
-    inherit src version;
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    passthru.updateScript = ./update.py;
-
-    meta = {
-      description = "J-Link Software and Documentation pack";
-      homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
-      changelog = "https://www.segger.com/downloads/jlink/ReleaseNotes_JLink.html";
-      license = lib.licenses.unfree;
-      platforms = lib.attrNames supported;
-      maintainers = with lib.maintainers; [
-        FlorianFranzen
-        h7x4
-        stargate01
-      ];
-    };
-  }
-)
diff --git a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
deleted file mode 100644
index a26145cc5f1f..000000000000
--- a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  src,
-  version,
-  autoPatchelfHook,
-  fontconfig,
-  xorg,
-}:
-
-stdenv.mkDerivation {
-  pname = "segger-jlink-qt4";
-  inherit src version;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-    fontconfig
-    xorg.libXrandr
-    xorg.libXfixes
-    xorg.libXcursor
-    xorg.libSM
-    xorg.libICE
-    xorg.libX11
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    # Install libraries
-    mkdir -p $out/lib
-    mv libQt* $out/lib
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Bundled QT4 libraries for the J-Link Software and Documentation pack";
-    homepage = "https://www.segger.com/downloads/jlink/#J-LinkSoftwareAndDocumentationPack";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ stargate01 ];
-    knownVulnerabilities = [
-      "This bundled version of Qt 4 has reached its end of life after 2015. See https://github.com/NixOS/nixpkgs/pull/174634"
-      "CVE-2023-43114"
-      "CVE-2023-38197"
-      "CVE-2023-37369"
-      "CVE-2023-34410"
-      "CVE-2023-32763"
-      "CVE-2023-32762"
-      "CVE-2023-32573"
-      "CVE-2022-25634"
-      "CVE-2020-17507"
-      "CVE-2020-0570"
-      "CVE-2018-21035"
-      "CVE-2018-19873"
-      "CVE-2018-19871"
-      "CVE-2018-19870"
-      "CVE-2018-19869"
-      "CVE-2015-1290"
-      "CVE-2014-0190"
-      "CVE-2013-0254"
-      "CVE-2012-6093"
-      "CVE-2012-5624"
-      "CVE-2009-2700"
-    ];
-  };
-}
diff --git a/pkgs/by-name/se/segger-jlink/source.nix b/pkgs/by-name/se/segger-jlink/source.nix
deleted file mode 100644
index 07887df66dab..000000000000
--- a/pkgs/by-name/se/segger-jlink/source.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  version = "874";
-  x86_64-linux = {
-    os = "Linux";
-    name = "x86_64";
-    ext = "tgz";
-    hash = "sha256-7Ny7G0DXhYTf6MYLmEUT7meYPNMrGLPDdvrVuYyETWA=";
-  };
-  i686-linux = {
-    os = "Linux";
-    name = "i386";
-    ext = "tgz";
-    hash = "sha256-pJ/2KSfoxvXMqAtlXbSXbxGh3zQec0zfZsEbdRw+CMU=";
-  };
-  aarch64-linux = {
-    os = "Linux";
-    name = "arm64";
-    ext = "tgz";
-    hash = "sha256-IgX30NgPAkQ4nsJRbVqTcW7y8XN8prmpG+/S0dpJriE=";
-  };
-  armv7l-linux = {
-    os = "Linux";
-    name = "arm";
-    ext = "tgz";
-    hash = "sha256-ZU4ibaO0Kg6/fVCthsV+scWdJuENcUHi187XN8OOdcw=";
-  };
-  aarch64-darwin = {
-    os = "MacOSX";
-    name = "arm64";
-    ext = "pkg";
-    hash = "sha256-wfK9cV2Ul3LGmqTwerS1+BR0BuhmCFZdXtWykwJqWCM=";
-  };
-  x86_64-darwin = {
-    os = "MacOSX";
-    name = "x86_64";
-    ext = "pkg";
-    hash = "sha256-4xgulHc4AtGr2CV1NIX02N0y75k5s9AXgX6jK6hXW9s=";
-  };
-}
diff --git a/pkgs/by-name/se/segger-jlink/update.py b/pkgs/by-name/se/segger-jlink/update.py
deleted file mode 100755
index 35e8586beb67..000000000000
--- a/pkgs/by-name/se/segger-jlink/update.py
+++ /dev/null
@@ -1,86 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 python3Packages.beautifulsoup4 python3Packages.requests
-
-import requests
-import subprocess
-
-from bs4 import BeautifulSoup
-from collections import namedtuple
-from pathlib import Path
-from tempfile import NamedTemporaryFile
-from textwrap import indent, dedent
-
-
-Arch = namedtuple('Architecture', ['os', 'name', 'ext'])
-ARCH_MAP = {
-    'x86_64-linux': Arch(os='Linux', name='x86_64', ext='tgz'),
-    'i686-linux': Arch(os='Linux', name='i386', ext='tgz'),
-    'aarch64-linux': Arch(os='Linux', name='arm64', ext='tgz'),
-    'armv7l-linux': Arch(os='Linux', name='arm', ext='tgz'),
-    'aarch64-darwin': Arch(os='MacOSX', name='arm64', ext='pkg'),
-    'x86_64-darwin': Arch(os='MacOSX', name='x86_64', ext='pkg'),
-}
-
-
-def find_latest_jlink_version() -> str:
-    try:
-        response = requests.get('https://www.segger.com/downloads/jlink/')
-        response.raise_for_status()
-    except requests.RequestException as e:
-        raise RuntimeError(f"Error fetching J-Link version: {e}")
-
-    soup = BeautifulSoup(response.text, 'html.parser')
-
-    jlink_download_tile = soup.find(lambda tag: tag.name == 'tbody' and "J-Link Software and Documentation pack" in tag.text)
-    version_select = jlink_download_tile.find('select')
-    version = next(o.text for o in version_select.find_all('option'))
-
-    if version is None:
-        raise RuntimeError("Could not find the J-Link version on the download page.")
-
-    return version.removeprefix('V').replace('.', '')
-
-
-def nar_hash(version: str, arch: Arch) -> str:
-    '''
-    Return the nar hash of 'version' for 'source'.
-    '''
-    url = f"https://www.segger.com/downloads/jlink/JLink_{arch.os}_V{version}_{arch.name}.{arch.ext}"
-    try:
-        response = requests.post(url, data={'accept_license_agreement': 'accepted'})
-        response.raise_for_status()
-    except requests.RequestException as e:
-        raise RuntimeError(f"Error downloading file from {url}: {e}")
-
-    with NamedTemporaryFile() as tmpfile:
-        tmpfile.write(response.content)
-        tmpfile.flush()
-        output = subprocess.check_output([
-            "nix",
-            "--extra-experimental-features", "nix-command",
-            "hash", "file", "--sri", tmpfile.name
-        ]).decode("utf8")
-
-    return output.strip()
-
-
-def update_source(version: str):
-    content = f'version = "{version}";\n'
-    for arch_nix, arch in ARCH_MAP.items():
-        nhash = nar_hash(version, arch)
-        content += dedent(f'''
-        {arch_nix} = {{
-          os = "{arch.os}";
-          name = "{arch.name}";
-          ext = "{arch.ext}";
-          hash = "{nhash}";
-        }};''').strip() + '\n'
-
-    content = '{\n' + indent(content, '  ') + '}\n'
-
-    with open(Path(__file__).parent / 'source.nix', 'w') as file:
-        file.write(content)
-
-
-if __name__ == '__main__':
-    update_source(find_latest_jlink_version())
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8880d26a6e64..e2510bfbee5d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2400,6 +2400,7 @@ mapAliases {
   scudcloud = throw "'scudcloud' has been removed as it was archived by upstream"; # Added 2025-07-24
   seafile-server = throw "'seafile-server' has been removed as it is unmaintained"; # Added 2025-08-21
   seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
+  segger-jlink = throw "'segger-jlink' has been dropped due to its dependency on QT4. 'libjlinkarm.so' is still available at 'segger-jlink-headless'"; # Added 2025-10-02
   semeru-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   semeru-jre-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   sensu = throw "sensu has been removed as the upstream project is deprecated. Consider using `sensu-go`"; # Added 2024-10-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..d0bdd2a7eec4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3995,8 +3995,6 @@ with pkgs;
 
   scfbuild = python3.pkgs.callPackage ../tools/misc/scfbuild { };
 
-  segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
-
   selectdefaultapplication = libsForQt5.callPackage ../applications/misc/selectdefaultapplication { };
 
   semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
