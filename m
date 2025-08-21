From: "Benjamin Lemouzy" <blemouzy.ml@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcompare4: rename from bcompare
Date: Thu, 21 Aug 2025 08:30:19 +0000
Message-ID: <435513.patch.5504ca76921c@nixpkgs.nixlore.dev>
In-Reply-To: <435513@nixpkgs.nixlore.dev>
References: <435513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435513/commits/5504ca76921c4c69444f9821749f518b77f51c55
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename bcompare to bcompare4 to prepare v5 addition.
See #424769.
---
 pkgs/by-name/bc/bcompare/package.nix  | 121 ------------------------
 pkgs/by-name/bc/bcompare4/package.nix | 127 ++++++++++++++++++++++++++
 2 files changed, 127 insertions(+), 121 deletions(-)
 delete mode 100644 pkgs/by-name/bc/bcompare/package.nix
 create mode 100644 pkgs/by-name/bc/bcompare4/package.nix

diff --git a/pkgs/by-name/bc/bcompare/package.nix b/pkgs/by-name/bc/bcompare/package.nix
deleted file mode 100644
index e0a0729bd9f8..000000000000
--- a/pkgs/by-name/bc/bcompare/package.nix
+++ /dev/null
@@ -1,121 +0,0 @@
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
-  libsForQt5,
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
-      url = "https://www.scootersoftware.com/bcompare-${version}_amd64.deb";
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
-      substituteInPlace $out/bin/bcompare \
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
-      libsForQt5.kio
-      libsForQt5.kservice
-      libsForQt5.ki18n
-      libsForQt5.kcoreaddons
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
diff --git a/pkgs/by-name/bc/bcompare4/package.nix b/pkgs/by-name/bc/bcompare4/package.nix
new file mode 100644
index 000000000000..90e805ca7d3b
--- /dev/null
+++ b/pkgs/by-name/bc/bcompare4/package.nix
@@ -0,0 +1,127 @@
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
+  pname = "bcompare4";
+  version = "4.4.7.28397";
+
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://www.scootersoftware.com/bcompare-${version}_amd64.deb";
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
+      substituteInPlace $out/bin/bcompare \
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
+
+    __structuredAttrs = true;
+    strictDeps = true;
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
+
+    __structuredAttrs = true;
+    strictDeps = true;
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
