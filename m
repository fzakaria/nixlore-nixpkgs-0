From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powertop: 2.15 -> 2.16.1
Date: Sun, 25 Oct 2026 20:22:04 +0000
Message-ID: <578968.patch.c7d5a0cd6f7c@nixpkgs.nixlore.dev>
In-Reply-To: <578968@nixpkgs.nixlore.dev>
References: <578968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578968/commits/c7d5a0cd6f7cca9bb37445568bfa8f21429d01c3
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build system has changed to meson, and some older patches are no longer relevant so they have been removed.
---
 pkgs/by-name/po/powertop/package.nix | 30 +++++++++++++++-------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/po/powertop/package.nix b/pkgs/by-name/po/powertop/package.nix
index 8758b32d2343..845aced08ab7 100644
--- a/pkgs/by-name/po/powertop/package.nix
+++ b/pkgs/by-name/po/powertop/package.nix
@@ -1,30 +1,33 @@
 {
   lib,
   stdenv,
-  autoconf-archive,
-  autoreconfHook,
   fetchFromGitHub,
+
+  meson,
+  ninja,
+  pkg-config,
+
   gettext,
   libnl,
+  libtraceevent,
+  libtracefs,
   ncurses,
-  nix-update-script,
   pciutils,
-  pkg-config,
-  powertop,
+
   testers,
-  xset,
-  zlib,
+  nix-update-script,
+  powertop,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "powertop";
-  version = "2.15";
+  version = "2.16.1";
 
   src = fetchFromGitHub {
     owner = "fenrus75";
     repo = "powertop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-53jfqt0dtMqMj3W3m6ravUTzApLQcljDHfdXejeZa4M=";
+    hash = "sha256-s60ToU99Oercf56icoowjS4L2FRFmB+KN7i3pEmsw4w=";
   };
 
   outputs = [
@@ -33,23 +36,22 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
+    meson
+    ninja
     pkg-config
   ];
 
   buildInputs = [
     gettext
     libnl
+    libtraceevent
+    libtracefs
     ncurses
     pciutils
-    zlib
   ];
 
   postPatch = ''
     substituteInPlace src/main.cpp --replace-fail "/sbin/modprobe" "modprobe"
-    substituteInPlace src/calibrate/calibrate.cpp --replace-fail "/usr/bin/xset" "${lib.getExe xset}"
-    substituteInPlace src/tuning/bluetooth.cpp --replace-fail "/usr/bin/hcitool" "hcitool"
   '';
 
   passthru = {
