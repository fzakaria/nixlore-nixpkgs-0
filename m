From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcompare: migrate to by-name
Date: Tue, 03 Mar 2026 14:56:15 +0000
Message-ID: <496234.patch.8bcd7304ff40@nixpkgs.nixlore.dev>
In-Reply-To: <496234@nixpkgs.nixlore.dev>
References: <496234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496234/commits/8bcd7304ff403e0cb3d122a3379aab022592458a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/bcompare/default.nix   | 124 ------------------
 pkgs/by-name/bc/bcompare/package.nix          | 121 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 121 insertions(+), 126 deletions(-)
 delete mode 100644 pkgs/applications/version-management/bcompare/default.nix
 create mode 100644 pkgs/by-name/bc/bcompare/package.nix

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
deleted file mode 100644
index fe357ff001c0..000000000000
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  lib,
-  autoPatchelfHook,
-  bzip2,
-  cairo,
-  fetchurl,
-  gdk-pixbuf,
-  glibc,
-  pango,
-  gtk2,
-  kcoreaddons,
-  ki18n,
-  kio,
-  kservice,
-  stdenv,
-  runtimeShell,
-  unzip,
-}:
-
-let
-  pname = "bcompare";
-  version = "4.4.7.28397";
-
-  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
-
-  srcs = {
-    x86_64-linux = fetchurl {
-      url = "https://www.scootersoftware.com/${pname}-${version}_amd64.deb";
-      sha256 = "sha256-4AWTSoYpVhGmBBxcwHXdg1CGd/04+8yL9pu+gHrsj6U";
-    };
-
-    x86_64-darwin = fetchurl {
-      url = "https://www.scootersoftware.com/BCompareOSX-${version}.zip";
-      sha256 = "sha256-qbpM6hJbv+APo+ed45k3GXrl1HnZRxD1uT2lvaN3oM4=";
-    };
-
-    aarch64-darwin = srcs.x86_64-darwin;
-  };
-
-  src = srcs.${stdenv.hostPlatform.system} or throwSystem;
-
-  linux = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
-    unpackPhase = ''
-      ar x $src
-      tar xfz data.tar.gz
-    '';
-
-    installPhase = ''
-      mkdir -p $out/{bin,lib,share}
-
-      cp -R usr/{bin,lib,share} $out/
-
-      # Remove library that refuses to be autoPatchelf'ed
-      rm $out/lib/beyondcompare/ext/bcompare_ext_kde.amd64.so
-
-      substituteInPlace $out/bin/${pname} \
-        --replace "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
-        --replace "ldd" "${glibc.bin}/bin/ldd" \
-        --replace "/bin/bash" "${runtimeShell}"
-
-      # Create symlink bzip2 library
-      ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/beyondcompare/libbz2.so.1.0
-    '';
-
-    nativeBuildInputs = [ autoPatchelfHook ];
-
-    buildInputs = [
-      (lib.getLib stdenv.cc.cc)
-      gtk2
-      pango
-      cairo
-      kio
-      kservice
-      ki18n
-      kcoreaddons
-      gdk-pixbuf
-      bzip2
-    ];
-
-    dontBuild = true;
-    dontConfigure = true;
-    dontWrapQtApps = true;
-  };
-
-  darwin = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      meta
-      ;
-    nativeBuildInputs = [ unzip ];
-
-    installPhase = ''
-      mkdir -p $out/Applications/BCompare.app
-      cp -R . $out/Applications/BCompare.app
-    '';
-  };
-
-  meta = {
-    description = "GUI application that allows to quickly and easily compare files and folders";
-    longDescription = ''
-      Beyond Compare is focused. Beyond Compare allows you to quickly and easily compare your files and folders.
-      By using simple, powerful commands you can focus on the differences you're interested in and ignore those you're not.
-      You can then merge the changes, synchronize your files, and generate reports for your records.
-    '';
-    homepage = "https://www.scootersoftware.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      ktor
-      arkivm
-    ];
-    platforms = builtins.attrNames srcs;
-    mainProgram = "bcompare";
-  };
-in
-if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/bc/bcompare/package.nix b/pkgs/by-name/bc/bcompare/package.nix
new file mode 100644
index 000000000000..322e8be653c5
--- /dev/null
+++ b/pkgs/by-name/bc/bcompare/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  autoPatchelfHook,
+  bzip2,
+  cairo,
+  fetchurl,
+  gdk-pixbuf,
+  glibc,
+  pango,
+  gtk2,
+  libsForQt5,
+  stdenv,
+  runtimeShell,
+  unzip,
+}:
+
+let
+  pname = "bcompare";
+  version = "4.4.7.28397";
+
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://www.scootersoftware.com/${pname}-${version}_amd64.deb";
+      sha256 = "sha256-4AWTSoYpVhGmBBxcwHXdg1CGd/04+8yL9pu+gHrsj6U";
+    };
+
+    x86_64-darwin = fetchurl {
+      url = "https://www.scootersoftware.com/BCompareOSX-${version}.zip";
+      sha256 = "sha256-qbpM6hJbv+APo+ed45k3GXrl1HnZRxD1uT2lvaN3oM4=";
+    };
+
+    aarch64-darwin = srcs.x86_64-darwin;
+  };
+
+  src = srcs.${stdenv.hostPlatform.system} or throwSystem;
+
+  linux = stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+    unpackPhase = ''
+      ar x $src
+      tar xfz data.tar.gz
+    '';
+
+    installPhase = ''
+      mkdir -p $out/{bin,lib,share}
+
+      cp -R usr/{bin,lib,share} $out/
+
+      # Remove library that refuses to be autoPatchelf'ed
+      rm $out/lib/beyondcompare/ext/bcompare_ext_kde.amd64.so
+
+      substituteInPlace $out/bin/${pname} \
+        --replace "/usr/lib/beyondcompare" "$out/lib/beyondcompare" \
+        --replace "ldd" "${glibc.bin}/bin/ldd" \
+        --replace "/bin/bash" "${runtimeShell}"
+
+      # Create symlink bzip2 library
+      ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/beyondcompare/libbz2.so.1.0
+    '';
+
+    nativeBuildInputs = [ autoPatchelfHook ];
+
+    buildInputs = [
+      (lib.getLib stdenv.cc.cc)
+      gtk2
+      pango
+      cairo
+      libsForQt5.kio
+      libsForQt5.kservice
+      libsForQt5.ki18n
+      libsForQt5.kcoreaddons
+      gdk-pixbuf
+      bzip2
+    ];
+
+    dontBuild = true;
+    dontConfigure = true;
+    dontWrapQtApps = true;
+  };
+
+  darwin = stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+    nativeBuildInputs = [ unzip ];
+
+    installPhase = ''
+      mkdir -p $out/Applications/BCompare.app
+      cp -R . $out/Applications/BCompare.app
+    '';
+  };
+
+  meta = {
+    description = "GUI application that allows to quickly and easily compare files and folders";
+    longDescription = ''
+      Beyond Compare is focused. Beyond Compare allows you to quickly and easily compare your files and folders.
+      By using simple, powerful commands you can focus on the differences you're interested in and ignore those you're not.
+      You can then merge the changes, synchronize your files, and generate reports for your records.
+    '';
+    homepage = "https://www.scootersoftware.com";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      ktor
+      arkivm
+    ];
+    platforms = builtins.attrNames srcs;
+    mainProgram = "bcompare";
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7dd32a0c162..b0c07cda898d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12495,8 +12495,6 @@ with pkgs;
 
   openbsd = callPackage ../os-specific/bsd/openbsd { };
 
-  bcompare = libsForQt5.callPackage ../applications/version-management/bcompare { };
-
   xp-pen-deco-01-v2-driver = libsForQt5.xp-pen-deco-01-v2-driver;
 
   radicle-node-unstable = callPackage ../by-name/ra/radicle-node/unstable.nix { };
