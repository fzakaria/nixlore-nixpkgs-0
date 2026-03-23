From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.qtile: sort & categorise inputs
Date: Mon, 23 Mar 2026 00:14:11 +0000
Message-ID: <502350.patch.8a98cf6627f1@nixpkgs.nixlore.dev>
In-Reply-To: <502350@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350/commits/8a98cf6627f192a55f43d90f8ef47fa0bbdf4e99
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile/default.nix          | 77 +++++++++++--------
 1 file changed, 47 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 7d90f5aaf6ab..1ca2185d1dae 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -2,53 +2,70 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # nativeBuildInputs
+  pkg-config,
+  wayland-scanner,
+
+  # dependencies
   cairocffi,
   dbus-fast,
-  aiohttp,
-  cairo,
-  cffi,
-  glib,
   iwlib,
   libcst,
-  libdrm,
-  libinput,
-  libxkbcommon,
   mpd2,
-  pango,
-  pixman,
-  pkg-config,
   psutil,
   pulsectl-asyncio,
   pygobject3,
   pytz,
   pyxdg,
-  setuptools,
-  setuptools-scm,
+  xcffib,
+  extraPackages ? [ ],
+
+  # buildInputs
+  cairo,
+  libinput,
+  libxcb-wm,
+  libxkbcommon,
   wayland,
-  wayland-protocols,
-  wayland-scanner,
   wlroots,
+  # environment & pypaBuildFlags
+  libdrm,
+  pixman,
+  glib,
+  pango,
   libxcb-cursor,
-  libxcb-wm,
-  xcffib,
-  nixosTests,
-  anyio,
-  fontconfig,
-  gdk-pixbuf,
-  gobject-introspection,
+
+  # propagatedBuildInputs
+  aiohttp,
+  cffi,
+  wayland-protocols,
+
+  # checkInputs
   gtk3,
-  isort,
   librsvg,
+
+  # nativeCheckInputs
+  pytestCheckHook,
   pytest-asyncio,
   pytest-httpbin,
   pytest-xdist,
-  pytestCheckHook,
   writableTmpDirAsHomeHook,
+  anyio,
+  fontconfig,
+  gdk-pixbuf,
+  gobject-introspection,
+  isort,
   wxsvg,
   xorg-server,
   xterm,
   xvfb,
-  extraPackages ? [ ],
+
+  # passthru.tests
+  nixosTests,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -116,10 +133,10 @@ buildPythonPackage (finalAttrs: {
   buildInputs = [
     cairo
     libinput
+    libxcb-wm
     libxkbcommon
     wayland
     wlroots
-    libxcb-wm
   ];
 
   propagatedBuildInputs = [
@@ -134,16 +151,16 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-httpbin
+    pytest-xdist
+    writableTmpDirAsHomeHook
     anyio
     fontconfig
     gdk-pixbuf
     gobject-introspection
     isort
-    pytest-asyncio
-    pytest-httpbin
-    pytest-xdist
-    pytestCheckHook
-    writableTmpDirAsHomeHook
     wxsvg
     xorg-server
     xterm
