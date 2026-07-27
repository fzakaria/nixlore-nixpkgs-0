From: "nanoknot" <nanoknot2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] workrave: 1.10.54 -> 1.11.1
Date: Mon, 27 Jul 2026 03:54:21 +0000
Message-ID: <546163.patch.d819dd352f7b@nixpkgs.nixlore.dev>
In-Reply-To: <546163@nixpkgs.nixlore.dev>
References: <546163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546163/commits/d819dd352f7b9e5bbe4480af2cabcaa31751d0ad
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rcaelers/workrave/blob/release/v1.11/NEWS

- switch to cmake from automake because of upstream.
- add fmt and spdlog
- add more optional dependencies
---
 pkgs/by-name/wo/workrave/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 033167a6788d..e8f71ab4c1ca 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -3,12 +3,9 @@
   stdenv,
   fetchFromGitHub,
   wrapGAppsHook3,
-  autoconf,
-  autoconf-archive,
-  automake,
+  cmake,
   gettext,
   intltool,
-  libtool,
   pkg-config,
   libice,
   libsm,
@@ -28,31 +25,34 @@
   gst_all_1,
   libsigcxx,
   boost,
+  fmt,
+  spdlog,
+  pulseaudio,
+  wayland-scanner,
   python3Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "workrave";
-  version = "1.10.54";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     repo = "workrave";
     owner = "rcaelers";
     rev = "v" + lib.concatStringsSep "_" (lib.splitVersion finalAttrs.version);
-    sha256 = "sha256-pbMkzwxgKc4vjFhBeOf513hFytYiTPST19L8Nq4CVTg=";
+    sha256 = "sha256-NfGgcJyTKokcAIffO7YrW3Zs8AHFJGyRaXOvw+n5KZk=";
   };
 
   nativeBuildInputs = [
-    autoconf
-    autoconf-archive
-    automake
+    cmake
     gettext
     intltool
-    libtool
     pkg-config
     wrapGAppsHook3
     python3Packages.jinja2
     gobject-introspection
+    wayland-scanner
+    spdlog
   ];
 
   buildInputs = [
@@ -75,10 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     libsigcxx
     boost
+    fmt
+    pulseaudio
   ];
 
-  preConfigure = "./autogen.sh";
-
   enableParallelBuilding = true;
 
   meta = {
