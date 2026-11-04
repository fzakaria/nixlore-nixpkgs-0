From: "Eduwardo Horibe" <eduhoribe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jprofiler: 14.0.5 -> 16.3.1, add versioned packages
Date: Wed, 04 Nov 2026 18:30:28 +0000
Message-ID: <583275.patch.91a87ba47e42@nixpkgs.nixlore.dev>
In-Reply-To: <583275@nixpkgs.nixlore.dev>
References: <583275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583275/commits/91a87ba47e4270bd61790513f9ce6885f2034e9a
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep older major releases available as jprofiler14 (14.0.6) and
jprofiler15 (15.0.4), with jprofiler defaulting to jprofiler16 (16.3.1).

https://www.ej-technologies.com/jprofiler/changelog
---
 pkgs/by-name/jp/jprofiler/14.nix      |  14 +++
 pkgs/by-name/jp/jprofiler/15.nix      |  14 +++
 pkgs/by-name/jp/jprofiler/16.nix      |  14 +++
 pkgs/by-name/jp/jprofiler/common.nix  | 137 ++++++++++++++++++++++++++
 pkgs/by-name/jp/jprofiler/package.nix | 131 +-----------------------
 pkgs/top-level/all-packages.nix       |  11 +++
 6 files changed, 192 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/by-name/jp/jprofiler/14.nix
 create mode 100644 pkgs/by-name/jp/jprofiler/15.nix
 create mode 100644 pkgs/by-name/jp/jprofiler/16.nix
 create mode 100644 pkgs/by-name/jp/jprofiler/common.nix

diff --git a/pkgs/by-name/jp/jprofiler/14.nix b/pkgs/by-name/jp/jprofiler/14.nix
new file mode 100644
index 000000000000..3a404a941657
--- /dev/null
+++ b/pkgs/by-name/jp/jprofiler/14.nix
@@ -0,0 +1,14 @@
+{
+  callPackage,
+  jdk11,
+}:
+
+callPackage ./common.nix {
+  version = "14.0.6";
+  jdk = jdk11;
+  icon = "i4j_extf_6_1u09tly_92xp8q.png";
+  hashes = {
+    linux = "sha256-dPRuqvyn/xc1zwWyWhn7lgX4E1UcBFA6AyZVXsWQejc=";
+    darwin = "sha256-rlAktkSUomh9xO7xHRiBMfPoQS4YVmYp/PClOe4PfqE=";
+  };
+}
diff --git a/pkgs/by-name/jp/jprofiler/15.nix b/pkgs/by-name/jp/jprofiler/15.nix
new file mode 100644
index 000000000000..80ddd320adc8
--- /dev/null
+++ b/pkgs/by-name/jp/jprofiler/15.nix
@@ -0,0 +1,14 @@
+{
+  callPackage,
+  jdk21,
+}:
+
+callPackage ./common.nix {
+  version = "15.0.4";
+  jdk = jdk21;
+  icon = "i4j_extf_12_v3vxop_wkw4tw.png";
+  hashes = {
+    linux = "sha256-/sdBcYhUoRsjg7snjKcQOYTgrmWSaO1T6lqLMgd7hsk=";
+    darwin = "sha256-FCsyMnZ/DEZFTN7/MebJsCcPaM8ODGntdeezZcETA5s=";
+  };
+}
diff --git a/pkgs/by-name/jp/jprofiler/16.nix b/pkgs/by-name/jp/jprofiler/16.nix
new file mode 100644
index 000000000000..c7bee2f10610
--- /dev/null
+++ b/pkgs/by-name/jp/jprofiler/16.nix
@@ -0,0 +1,14 @@
+{
+  callPackage,
+  jdk25,
+}:
+
+callPackage ./common.nix {
+  version = "16.3.1";
+  jdk = jdk25;
+  icon = "i4j_extf_12_11o2e4f_wkw4tw.png";
+  hashes = {
+    linux = "sha256-eALNgufp2xhU+3KnzkfTYgQxx2pPrBQCoCAYbnrkl7c=";
+    darwin = "sha256-LetpdiajIoLyEDliLgwjfc+Hs6Q2QQOXcUwHmNt3ErA=";
+  };
+}
diff --git a/pkgs/by-name/jp/jprofiler/common.nix b/pkgs/by-name/jp/jprofiler/common.nix
new file mode 100644
index 000000000000..ecc7f078d399
--- /dev/null
+++ b/pkgs/by-name/jp/jprofiler/common.nix
@@ -0,0 +1,137 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  _7zz,
+  jdk,
+  version,
+  hashes,
+  icon,
+}:
+
+let
+  pname = "jprofiler";
+  nameApp = "JProfiler";
+
+  meta = {
+    description = "Java profiler for deep JVM analysis";
+    longDescription = ''
+      JProfiler bridges high-level analytics and low-level JVM data,
+      delivering unmatched insights to solve your toughest performance
+      problems, memory leaks, threading issues, and higher-level problems in
+      technologies like JDBC, JPA, and more.
+    '';
+    homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
+    license = lib.licenses.unfree;
+    maintainers = [ ];
+  };
+
+  src =
+    if stdenv.hostPlatform.isLinux then
+      fetchurl {
+        url = "https://download.ej-technologies.com/jprofiler/jprofiler_linux_${
+          lib.replaceStrings [ "." ] [ "_" ] version
+        }.tar.gz";
+        hash = hashes.linux;
+      }
+    else
+      fetchurl {
+        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_macos_${
+          lib.replaceStrings [ "." ] [ "_" ] version
+        }.dmg";
+        hash = hashes.darwin;
+      };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      comment = meta.description;
+      desktopName = nameApp;
+      genericName = "Java Profiler Tool";
+      categories = [ "Development" ];
+    })
+  ];
+
+  linux = stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      desktopItems
+      ;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      makeWrapper
+      copyDesktopItems
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r . $out
+
+      rm -f $out/bin/updater
+      rm -rf $out/bin/linux-ppc*
+      rm -rf $out/bin/linux-armhf
+      rm -rf $out/bin/linux-musl*
+
+      for f in $(find $out/bin -type f -executable); do
+        wrapProgram $f --set JAVA_HOME "${jdk.home}"
+      done
+
+      install -Dm644 ".install4j/${icon}" \
+        "$out/share/icons/hicolor/256x256/apps/jprofiler.png"
+
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      platforms = lib.platforms.linux;
+    };
+  };
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version src;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      makeWrapper
+      _7zz
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      7zz x -snld $src -x!JProfiler/\[\]
+
+      runHook postUnpack
+    '';
+
+    sourceRoot = nameApp;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+      cp -R ${nameApp}.app $out/Applications/
+      makeWrapper $out/Applications/${nameApp}.app/Contents/MacOS/JavaApplicationStub $out/bin/${pname}
+
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      platforms = lib.platforms.darwin;
+    };
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/jp/jprofiler/package.nix b/pkgs/by-name/jp/jprofiler/package.nix
index b3edb81d81cd..56df0b261b7b 100644
--- a/pkgs/by-name/jp/jprofiler/package.nix
+++ b/pkgs/by-name/jp/jprofiler/package.nix
@@ -1,130 +1,3 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  makeDesktopItem,
-  copyDesktopItems,
-  _7zz,
-  jdk11,
-}:
+{ jprofiler16 }:
 
-let
-  jdk = jdk11;
-  pname = "jprofiler";
-  version = "14.0.5";
-  nameApp = "JProfiler";
-
-  meta = {
-    description = "Java profiler for deep JVM analysis";
-    longDescription = ''
-      JProfiler bridges high-level analytics and low-level JVM data,
-      delivering unmatched insights to solve your toughest performance
-      problems, memory leaks, threading issues, and higher-level problems in
-      technologies like JDBC, JPA, and more.
-    '';
-    homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-  };
-
-  src =
-    if stdenv.hostPlatform.isLinux then
-      fetchurl {
-        url = "https://download.ej-technologies.com/jprofiler/jprofiler_linux_${
-          lib.replaceStrings [ "." ] [ "_" ] version
-        }.tar.gz";
-        hash = "sha256-S7e2WurDJ0ePzpMg0YK94Mn0eHfb8/jNmf0kYts2Y0M=";
-      }
-    else
-      fetchurl {
-        url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_macos_${
-          lib.replaceStrings [ "." ] [ "_" ] version
-        }.dmg";
-        hash = "sha256-HPGh+dRfLuQprpgnu8oFboHUB1xvFqPblJcowqgZ5KA=";
-      };
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
-      comment = meta.description;
-      desktopName = nameApp;
-      genericName = "Java Profiler Tool";
-      categories = [ "Development" ];
-    })
-  ];
-
-  linux = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      src
-      desktopItems
-      ;
-
-    nativeBuildInputs = [
-      makeWrapper
-      copyDesktopItems
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r . $out
-
-      rm -f $out/bin/updater
-      rm -rf $out/bin/linux-ppc*
-      rm -rf $out/bin/linux-armhf
-      rm -rf $out/bin/linux-musl*
-
-      for f in $(find $out/bin -type f -executable); do
-        wrapProgram $f --set JAVA_HOME "${jdk.home}"
-      done
-
-      install -Dm644 "./.install4j/i4j_extf_7_1u09tly_16qtnph.png" \
-        "$out/share/icons/hicolor/scalable/apps/jprofiler.png"
-
-      runHook postInstall
-    '';
-
-    meta = meta // {
-      platforms = lib.platforms.linux;
-    };
-  };
-
-  darwin = stdenv.mkDerivation {
-    inherit pname version src;
-
-    nativeBuildInputs = [
-      makeWrapper
-      _7zz
-    ];
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      7zz x -snld $src -x!JProfiler/\[\]
-
-      runHook postUnpack
-    '';
-
-    sourceRoot = nameApp;
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/{Applications,bin}
-      cp -R ${nameApp}.app $out/Applications/
-      makeWrapper $out/Applications/${nameApp}.app/Contents/MacOS/JavaApplicationStub $out/bin/${pname}
-
-      runHook postInstall
-    '';
-
-    meta = meta // {
-      platforms = lib.platforms.darwin;
-    };
-  };
-in
-if stdenv.hostPlatform.isDarwin then darwin else linux
+jprofiler16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86bcc4114921..eeda75a2088e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8041,6 +8041,17 @@ with pkgs;
 
   jackmix_jack1 = jackmix.override { jack = jack1; };
 
+  inherit
+    ({
+      jprofiler14 = callPackage ../by-name/jp/jprofiler/14.nix { };
+      jprofiler15 = callPackage ../by-name/jp/jprofiler/15.nix { };
+      jprofiler16 = callPackage ../by-name/jp/jprofiler/16.nix { };
+    })
+    jprofiler14
+    jprofiler15
+    jprofiler16
+    ;
+
   inherit (callPackage ../applications/networking/cluster/k3s { })
     k3s_1_35
     k3s_1_36
