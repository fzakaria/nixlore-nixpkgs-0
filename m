From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] ladspa{H,-sdk}: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:44 +0000
Message-ID: <454032.patch.343db01d3188@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/343db01d3188f6e0de3c822033fa25c8e7e34696
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/ladspa-sdk/default.nix | 50 -------------------
 .../applications/audio/ladspa-sdk/ladspah.nix | 30 -----------
 pkgs/by-name/la/ladspa-sdk/package.nix        | 50 +++++++++++++++++++
 pkgs/by-name/la/ladspaH/package.nix           | 30 +++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 80 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/audio/ladspa-sdk/default.nix
 delete mode 100644 pkgs/applications/audio/ladspa-sdk/ladspah.nix
 create mode 100644 pkgs/by-name/la/ladspa-sdk/package.nix
 create mode 100644 pkgs/by-name/la/ladspaH/package.nix

diff --git a/pkgs/applications/audio/ladspa-sdk/default.nix b/pkgs/applications/audio/ladspa-sdk/default.nix
deleted file mode 100644
index 0103db6a7422..000000000000
--- a/pkgs/applications/audio/ladspa-sdk/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ladspa-sdk";
-  version = "1.15";
-  src = fetchurl {
-    url = "https://www.ladspa.org/download/ladspa_sdk_${version}.tgz";
-    sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
-  };
-
-  sourceRoot = "ladspa_sdk_${version}/src";
-
-  strictDeps = true;
-
-  patchPhase = ''
-    sed -i 's@/usr/@$(out)/@g'  Makefile
-    substituteInPlace Makefile \
-      --replace /tmp/test.wav $NIX_BUILD_TOP/${sourceRoot}/test.wav
-  '';
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "CPP=${stdenv.cc.targetPrefix}c++"
-  ];
-
-  # The default target also runs tests, which we don't want to do in
-  # the build phase as it would break cross.
-  buildFlags = [ "targets" ];
-
-  # Tests try to create and play a sound file.  Playing will fail, but
-  # it's probably still useful to run the part that creates the file.
-  doCheck = true;
-
-  meta = {
-    description = "SDK for the LADSPA audio plugin standard";
-    longDescription = ''
-      The LADSPA SDK, including the ladspa.h API header file,
-      ten example LADSPA plugins and
-      three example programs (applyplugin, analyseplugin and listplugins).
-    '';
-    homepage = "http://www.ladspa.org/ladspa_sdk/overview.html";
-    license = lib.licenses.lgpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/ladspa-sdk/ladspah.nix b/pkgs/applications/audio/ladspa-sdk/ladspah.nix
deleted file mode 100644
index fae714eb19ae..000000000000
--- a/pkgs/applications/audio/ladspa-sdk/ladspah.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-stdenv.mkDerivation rec {
-  pname = "ladspa.h";
-  version = "1.15";
-  src = fetchurl {
-    url = "https://www.ladspa.org/download/ladspa_sdk_${version}.tgz";
-    sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
-  };
-
-  installPhase = ''
-    mkdir -p $out/include
-    cp src/ladspa.h $out/include/ladspa.h
-  '';
-
-  meta = {
-    description = "LADSPA format audio plugins header file";
-    longDescription = ''
-      The ladspa.h API header file from the LADSPA SDK.
-      For the full SDK, use the ladspa-sdk package.
-    '';
-    homepage = "http://www.ladspa.org/ladspa_sdk/overview.html";
-    license = lib.licenses.lgpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/la/ladspa-sdk/package.nix b/pkgs/by-name/la/ladspa-sdk/package.nix
new file mode 100644
index 000000000000..6f154ea224d8
--- /dev/null
+++ b/pkgs/by-name/la/ladspa-sdk/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ladspa-sdk";
+  version = "1.15";
+  src = fetchurl {
+    url = "https://www.ladspa.org/download/ladspa_sdk_${finalAttrs.version}.tgz";
+    sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
+  };
+
+  sourceRoot = "ladspa_sdk_${finalAttrs.version}/src";
+
+  strictDeps = true;
+
+  patchPhase = ''
+    sed -i 's@/usr/@$(out)/@g'  Makefile
+    substituteInPlace Makefile \
+      --replace /tmp/test.wav $NIX_BUILD_TOP/${finalAttrs.sourceRoot}/test.wav
+  '';
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CPP=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  # The default target also runs tests, which we don't want to do in
+  # the build phase as it would break cross.
+  buildFlags = [ "targets" ];
+
+  # Tests try to create and play a sound file.  Playing will fail, but
+  # it's probably still useful to run the part that creates the file.
+  doCheck = true;
+
+  meta = {
+    description = "SDK for the LADSPA audio plugin standard";
+    longDescription = ''
+      The LADSPA SDK, including the ladspa.h API header file,
+      ten example LADSPA plugins and
+      three example programs (applyplugin, analyseplugin and listplugins).
+    '';
+    homepage = "http://www.ladspa.org/ladspa_sdk/overview.html";
+    license = lib.licenses.lgpl2;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/la/ladspaH/package.nix b/pkgs/by-name/la/ladspaH/package.nix
new file mode 100644
index 000000000000..7c2515002b1c
--- /dev/null
+++ b/pkgs/by-name/la/ladspaH/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ladspa.h";
+  version = "1.15";
+  src = fetchurl {
+    url = "https://www.ladspa.org/download/ladspa_sdk_${finalAttrs.version}.tgz";
+    sha256 = "1vgx54cgsnc3ncl9qbgjbmq12c444xjafjkgr348h36j16draaa2";
+  };
+
+  installPhase = ''
+    mkdir -p $out/include
+    cp src/ladspa.h $out/include/ladspa.h
+  '';
+
+  meta = {
+    description = "LADSPA format audio plugins header file";
+    longDescription = ''
+      The ladspa.h API header file from the LADSPA SDK.
+      For the full SDK, use the ladspa-sdk package.
+    '';
+    homepage = "http://www.ladspa.org/ladspa_sdk/overview.html";
+    license = lib.licenses.lgpl2;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2431e91887a0..45b2ee319010 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11647,14 +11647,10 @@ with pkgs;
 
   kvirc = libsForQt5.callPackage ../applications/networking/irc/kvirc { };
 
-  ladspaH = callPackage ../applications/audio/ladspa-sdk/ladspah.nix { };
-
   ladspaPlugins = callPackage ../applications/audio/ladspa-plugins {
     fftw = fftwSinglePrec;
   };
 
-  ladspa-sdk = callPackage ../applications/audio/ladspa-sdk { };
-
   lemonbar = callPackage ../applications/window-managers/lemonbar { };
 
   lemonbar-xft = callPackage ../applications/window-managers/lemonbar/xft.nix { };
