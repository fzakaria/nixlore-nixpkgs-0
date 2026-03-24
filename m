From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbass,libbass_fx,libbassmidi,libbassmix: migrate to by-name
Date: Tue, 24 Mar 2026 00:13:00 +0000
Message-ID: <502872.patch.63d530f94260@nixpkgs.nixlore.dev>
In-Reply-To: <502872@nixpkgs.nixlore.dev>
References: <502872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502872/commits/63d530f9426040b985973fa3f76b3d2303a6ab81
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbass/package.nix           |  55 +++++++++
 pkgs/by-name/li/libbass_fx/package.nix        |  55 +++++++++
 pkgs/by-name/li/libbassmidi/package.nix       |  55 +++++++++
 pkgs/by-name/li/libbassmix/package.nix        |  55 +++++++++
 .../libraries/audio/libbass/default.nix       | 111 ------------------
 pkgs/top-level/all-packages.nix               |   5 -
 6 files changed, 220 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/li/libbass/package.nix
 create mode 100644 pkgs/by-name/li/libbass_fx/package.nix
 create mode 100644 pkgs/by-name/li/libbassmidi/package.nix
 create mode 100644 pkgs/by-name/li/libbassmix/package.nix
 delete mode 100644 pkgs/development/libraries/audio/libbass/default.nix

diff --git a/pkgs/by-name/li/libbass/package.nix b/pkgs/by-name/li/libbass/package.nix
new file mode 100644
index 000000000000..f441430ce73c
--- /dev/null
+++ b/pkgs/by-name/li/libbass/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  unzip,
+  fetchurl,
+}:
+
+let
+  soMapping = {
+    "i686-linux" = "libs/x86/libbass.so";
+    "x86_64-linux" = "libs/x86_64/libbass.so";
+    "armv7l-linux" = "libs/armhf/libbass.so";
+    "aarch64-linux" = "libs/aarch64/libbass.so";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "libbass";
+  version = "2.4.18.3";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20251222154947/https://www.un4seen.com/files/bass24-linux.zip";
+    hash = "sha256-3iZk+9MaGn7vTbSNprjChICMXhk8Pu4hWHIR3peGkXI=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  dontBuild = true;
+
+  unpackCmd = ''
+    mkdir out
+    ${unzip}/bin/unzip $curSrc -d out
+  '';
+
+  installPhase =
+    let
+      system = stdenv.hostPlatform.system;
+      soFile =
+        if soMapping ? ${system} then
+          soMapping.${system}
+        else
+          throw "${pname} not packaged for ${system} (yet).";
+    in
+    ''
+      mkdir -p $out/{lib,include}
+      install -m644 -t $out/lib/ ${soFile}
+      install -m644 -t $out/include/ c/bass.h
+    '';
+
+  meta = {
+    description = "Shareware audio library";
+    homepage = "https://www.un4seen.com/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = builtins.attrNames soMapping;
+    maintainers = with lib.maintainers; [ poz ];
+  };
+}
diff --git a/pkgs/by-name/li/libbass_fx/package.nix b/pkgs/by-name/li/libbass_fx/package.nix
new file mode 100644
index 000000000000..6b9cfa42331c
--- /dev/null
+++ b/pkgs/by-name/li/libbass_fx/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  unzip,
+  fetchurl,
+}:
+
+let
+  soMapping = {
+    "i686-linux" = "libs/x86/libbass_fx.so";
+    "x86_64-linux" = "libs/x86_64/libbass_fx.so";
+    "armv7l-linux" = "libs/armhf/libbass_fx.so";
+    "aarch64-linux" = "libs/aarch64/libbass_fx.so";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "libbass_fx";
+  version = "2.4.12.6";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250627192213/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
+    hash = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  dontBuild = true;
+
+  unpackCmd = ''
+    mkdir out
+    ${unzip}/bin/unzip $curSrc -d out
+  '';
+
+  installPhase =
+    let
+      system = stdenv.hostPlatform.system;
+      soFile =
+        if soMapping ? ${system} then
+          soMapping.${system}
+        else
+          throw "${pname} not packaged for ${system} (yet).";
+    in
+    ''
+      mkdir -p $out/{lib,include}
+      install -m644 -t $out/lib/ ${soFile}
+      install -m644 -t $out/include/ C/bass_fx.h
+    '';
+
+  meta = {
+    description = "Shareware audio library (bass_fx)";
+    homepage = "https://www.un4seen.com/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = builtins.attrNames soMapping;
+    maintainers = with lib.maintainers; [ poz ];
+  };
+}
diff --git a/pkgs/by-name/li/libbassmidi/package.nix b/pkgs/by-name/li/libbassmidi/package.nix
new file mode 100644
index 000000000000..4abf2ba05412
--- /dev/null
+++ b/pkgs/by-name/li/libbassmidi/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  unzip,
+  fetchurl,
+}:
+
+let
+  soMapping = {
+    "i686-linux" = "libs/x86/libbassmidi.so";
+    "x86_64-linux" = "libs/x86_64/libbassmidi.so";
+    "armv7l-linux" = "libs/armhf/libbassmidi.so";
+    "aarch64-linux" = "libs/aarch64/libbassmidi.so";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "libbassmidi";
+  version = "2.4.15.3";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20240501180447/http://www.un4seen.com/files/bassmidi24-linux.zip";
+    hash = "sha256-HrF1chhGk32bKN3jwal44Tz/ENGe/zORsrLPeGAv1OE=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  dontBuild = true;
+
+  unpackCmd = ''
+    mkdir out
+    ${unzip}/bin/unzip $curSrc -d out
+  '';
+
+  installPhase =
+    let
+      system = stdenv.hostPlatform.system;
+      soFile =
+        if soMapping ? ${system} then
+          soMapping.${system}
+        else
+          throw "${pname} not packaged for ${system} (yet).";
+    in
+    ''
+      mkdir -p $out/{lib,include}
+      install -m644 -t $out/lib/ ${soFile}
+      install -m644 -t $out/include/ bassmidi.h
+    '';
+
+  meta = {
+    description = "Shareware audio library (bassmidi)";
+    homepage = "https://www.un4seen.com/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = builtins.attrNames soMapping;
+    maintainers = with lib.maintainers; [ poz ];
+  };
+}
diff --git a/pkgs/by-name/li/libbassmix/package.nix b/pkgs/by-name/li/libbassmix/package.nix
new file mode 100644
index 000000000000..f63316d2601b
--- /dev/null
+++ b/pkgs/by-name/li/libbassmix/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  unzip,
+  fetchurl,
+}:
+
+let
+  soMapping = {
+    "i686-linux" = "libs/x86/libbassmix.so";
+    "x86_64-linux" = "libs/x86_64/libbassmix.so";
+    "armv7l-linux" = "libs/armhf/libbassmix.so";
+    "aarch64-linux" = "libs/aarch64/libbassmix.so";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "libbassmix";
+  version = "2.4.12";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20240930183631/https://www.un4seen.com/files/bassmix24-linux.zip";
+    hash = "sha256-oxxBhsjeLvUodg2SOMDH4wUy5na3nxLTqYkB+iXbOgA=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  dontBuild = true;
+
+  unpackCmd = ''
+    mkdir out
+    ${unzip}/bin/unzip $curSrc -d out
+  '';
+
+  installPhase =
+    let
+      system = stdenv.hostPlatform.system;
+      soFile =
+        if soMapping ? ${system} then
+          soMapping.${system}
+        else
+          throw "${pname} not packaged for ${system} (yet).";
+    in
+    ''
+      mkdir -p $out/{lib,include}
+      install -m644 -t $out/lib/ ${soFile}
+      install -m644 -t $out/include/ bassmix.h
+    '';
+
+  meta = {
+    description = "Shareware audio library (bassmix)";
+    homepage = "https://www.un4seen.com/";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = builtins.attrNames soMapping;
+    maintainers = with lib.maintainers; [ poz ];
+  };
+}
diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
deleted file mode 100644
index 48a1c8bffb62..000000000000
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  unzip,
-  fetchurl,
-}:
-
-# Upstream changes files in-place, to update:
-# 1. Check latest version at http://www.un4seen.com/
-# 2. Update `version`s and `hash` sums.
-# See also http://www.un4seen.com/forum/?topic=18614.0
-
-# Internet Archive used due to upstream URLs being unstable
-
-let
-  allBass = {
-    bass = {
-      h = "c/bass.h";
-      version = "2.4.18.3";
-      so = {
-        i686_linux = "libs/x86/libbass.so";
-        x86_64-linux = "libs/x86_64/libbass.so";
-        armv7l-linux = "libs/armhf/libbass.so";
-        aarch64-linux = "libs/aarch64/libbass.so";
-      };
-      url = "https://web.archive.org/web/20251222154947/https://www.un4seen.com/files/bass24-linux.zip";
-      hash = "sha256-3iZk+9MaGn7vTbSNprjChICMXhk8Pu4hWHIR3peGkXI=";
-    };
-
-    bass_fx = {
-      h = "C/bass_fx.h";
-      version = "2.4.12.6";
-      so = {
-        i686_linux = "libs/x86/libbass_fx.so";
-        x86_64-linux = "libs/x86_64/libbass_fx.so";
-        armv7l-linux = "libs/armhf/libbass_fx.so";
-        aarch64-linux = "libs/aarch64/libbass_fx.so";
-      };
-      url = "https://web.archive.org/web/20250627192213/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
-      hash = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
-    };
-
-    bassmidi = {
-      h = "bassmidi.h";
-      version = "2.4.15.3";
-      so = {
-        i686_linux = "libs/x86/libbassmidi.so";
-        x86_64-linux = "libs/x86_64/libbassmidi.so";
-        armv7l-linux = "libs/armhf/libbassmidi.so";
-        aarch64-linux = "libs/aarch64/libbassmidi.so";
-      };
-      url = "https://web.archive.org/web/20240501180447/http://www.un4seen.com/files/bassmidi24-linux.zip";
-      hash = "sha256-HrF1chhGk32bKN3jwal44Tz/ENGe/zORsrLPeGAv1OE=";
-    };
-
-    bassmix = {
-      h = "bassmix.h";
-      version = "2.4.12";
-      so = {
-        i686_linux = "libs/x86/libbassmix.so";
-        x86_64-linux = "libs/x86_64/libbassmix.so";
-        armv7l-linux = "libs/armhf/libbassmix.so";
-        aarch64-linux = "libs/aarch64/libbassmix.so";
-      };
-      url = "https://web.archive.org/web/20240930183631/https://www.un4seen.com/files/bassmix24-linux.zip";
-      hash = "sha256-oxxBhsjeLvUodg2SOMDH4wUy5na3nxLTqYkB+iXbOgA=";
-    };
-  };
-
-  dropBass =
-    name: bass:
-    stdenv.mkDerivation {
-      pname = "lib${name}";
-      inherit (bass) version;
-
-      src = fetchurl {
-        inherit (bass) hash url;
-      };
-
-      unpackCmd = ''
-        mkdir out
-        ${unzip}/bin/unzip $curSrc -d out
-      '';
-
-      lpropagatedBuildInputs = [ unzip ];
-      dontBuild = true;
-      installPhase =
-        let
-          so =
-            if bass.so ? ${stdenv.hostPlatform.system} then
-              bass.so.${stdenv.hostPlatform.system}
-            else
-              throw "${name} not packaged for ${stdenv.hostPlatform.system} (yet).";
-        in
-        ''
-          mkdir -p $out/{lib,include}
-          install -m644 -t $out/lib/ ${so}
-          install -m644 -t $out/include/ ${bass.h}
-        '';
-
-      meta = {
-        description = "Shareware audio library";
-        homepage = "https://www.un4seen.com/";
-        license = lib.licenses.unfreeRedistributable;
-        platforms = builtins.attrNames bass.so;
-        maintainers = with lib.maintainers; [ poz ];
-      };
-    };
-
-in
-lib.mapAttrs dropBass allBass
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9732092816f4..fc1601e15451 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6666,11 +6666,6 @@ with pkgs;
   libappindicator-gtk2 = libappindicator.override { gtkVersion = "2"; };
   libappindicator-gtk3 = libappindicator.override { gtkVersion = "3"; };
 
-  libbass = (callPackage ../development/libraries/audio/libbass { }).bass;
-  libbass_fx = (callPackage ../development/libraries/audio/libbass { }).bass_fx;
-  libbassmidi = (callPackage ../development/libraries/audio/libbass { }).bassmidi;
-  libbassmix = (callPackage ../development/libraries/audio/libbass { }).bassmix;
-
   libcamera-qcam = callPackage ../by-name/li/libcamera/package.nix { withQcam = true; };
 
   libcanberra-gtk2 = pkgs.libcanberra.override {
