From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] treewide: rename all references to xorg.xvfb to xvfb
Date: Sat, 10 Jan 2026 21:51:58 +0000
Message-ID: <478832.patch.659c89f115b0@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/659c89f115b026af27005d11943aa1fc102c97b2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/fl/flaresolverr/package.nix                    | 4 ++--
 pkgs/by-name/li/libxkbcommon_8/package.nix                  | 4 ++--
 pkgs/by-name/no/normcap/package.nix                         | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                        | 3 ++-
 pkgs/by-name/so/socalabs-sid/package.nix                    | 3 ++-
 pkgs/development/python-modules/i3ipc/default.nix           | 4 ++--
 .../development/python-modules/pyvirtualdisplay/default.nix | 3 ++-
 pkgs/development/python-modules/xcffib/default.nix          | 4 ++--
 pkgs/development/python-modules/xlib/default.nix            | 3 ++-
 pkgs/development/python-modules/xvfbwrapper/default.nix     | 6 +++---
 pkgs/tools/misc/xvfb-run/default.nix                        | 4 ++--
 11 files changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index 8375fe0d3601..66f2d85cfe3a 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -8,7 +8,7 @@
   chromium,
   python3,
   undetected-chromedriver,
-  xorg,
+  xvfb,
 
   nixosTests,
 }:
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${python}/bin/python $out/bin/flaresolverr \
       --add-flags "$out/share/flaresolverr-${finalAttrs.version}/src/flaresolverr.py" \
-      --prefix PATH : "${lib.makeBinPath [ xorg.xvfb ]}"
+      --prefix PATH : "${lib.makeBinPath [ xvfb ]}"
   '';
 
   passthru = {
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 40ebb5c6cecb..899b321079e7 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -14,7 +14,7 @@
   libX11,
   # To enable the "interactive-wayland" subcommand of xkbcli. This is the
   # wayland equivalent of `xev` on X11.
-  xorg,
+  xvfb,
   withWaylandTools ? stdenv.hostPlatform.isLinux,
   wayland,
   wayland-protocols,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     doxygen
   ]
-  ++ lib.optional stdenv.isLinux xorg.xvfb
+  ++ lib.optional stdenv.isLinux xvfb
   ++ lib.optional withWaylandTools wayland-scanner;
 
   buildInputs = [
diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 0a11ff68e06d..9c1684bd4ba8 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -7,7 +7,7 @@
   leptonica,
   wl-clipboard,
   libnotify,
-  xorg,
+  xvfb,
   makeDesktopItem,
   copyDesktopItems,
 }:
@@ -114,7 +114,7 @@ ps.buildPythonApplication rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       ps.pytest-xvfb
-      xorg.xvfb
+      xvfb
     ];
 
   preCheck = ''
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 3d35d5e0dba7..cd65ae54b2db 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -13,6 +13,7 @@
   zenity,
   curl,
   xorg,
+  xvfb,
   python3,
   libsysprof-capture,
   pcre2,
@@ -68,7 +69,7 @@ stdenv.mkDerivation {
     xorg.libXrandr
     xorg.libXdmcp
     xorg.libXtst
-    xorg.xvfb
+    xvfb
     libsysprof-capture
     pcre2
     util-linux
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index 31cdba5fd795..9ebedbcdcbbd 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   xorg,
+  xvfb,
   freetype,
   expat,
   libGL,
@@ -78,7 +79,7 @@ stdenv.mkDerivation {
     xorg.libXrandr
     xorg.libXtst
     xorg.libXdmcp
-    xorg.xvfb
+    xvfb
     libGL
     libjack2
     libsysprof-capture
diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 5f0cb57b6d21..e5992995c23d 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -12,7 +12,7 @@
   pytest-timeout,
   pytest-xvfb,
   i3,
-  xorg,
+  xvfb,
   xdpyinfo,
 }:
 
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     pytest-xvfb
     i3
     xdpyinfo
-    xorg.xvfb
+    xvfb
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/pyvirtualdisplay/default.nix b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
index a9768b8ee620..0a04b93bba42 100644
--- a/pkgs/development/python-modules/pyvirtualdisplay/default.nix
+++ b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   replaceVars,
   xorg,
+  xvfb,
   xmessage,
   xdpyinfo,
   xauth,
@@ -55,7 +56,7 @@ buildPythonPackage rec {
     (vncdo.overridePythonAttrs { doCheck = false; })
     xorg.xorgserver
     xmessage
-    xorg.xvfb
+    xvfb
   ];
 
   pytestFlags = [ "-v" ];
diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index 2a67d6fccad4..743330ba39a9 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -4,7 +4,7 @@
   cffi,
   fetchPypi,
   pytestCheckHook,
-  xorg,
+  xvfb,
   xeyes,
   libxcb,
 }:
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     xeyes
-    xorg.xvfb
+    xvfb
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index 088e0bca49a4..c5fe50121f9c 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -7,6 +7,7 @@
   setuptools,
   setuptools-scm,
   xorg,
+  xvfb,
   xauth,
   mock,
   pytestCheckHook,
@@ -40,7 +41,7 @@ buildPythonPackage rec {
     mock
     util-linux
     xauth
-    xorg.xvfb
+    xvfb
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/xvfbwrapper/default.nix b/pkgs/development/python-modules/xvfbwrapper/default.nix
index 0bb68452cbbe..4a11aeb783a4 100644
--- a/pkgs/development/python-modules/xvfbwrapper/default.nix
+++ b/pkgs/development/python-modules/xvfbwrapper/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  xorg,
+  xvfb,
   pytestCheckHook,
 }:
 
@@ -21,11 +21,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ xorg.xvfb ];
+  dependencies = [ xvfb ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    xorg.xvfb
+    xvfb
   ];
 
   meta = {
diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
index d70ee0ede206..8f6563cd2fb3 100644
--- a/pkgs/tools/misc/xvfb-run/default.nix
+++ b/pkgs/tools/misc/xvfb-run/default.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   makeWrapper,
-  xorg,
+  xvfb,
   getopt,
   xauth,
   util-linux,
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation {
       --prefix PATH : ${
         lib.makeBinPath [
           getopt
-          xorg.xvfb
+          xvfb
           xauth
           which
           util-linux
