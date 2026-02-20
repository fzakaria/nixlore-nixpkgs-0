From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: Add support for FreeBSD
Date: Fri, 20 Feb 2026 15:19:49 +0000
Message-ID: <492492.patch.69d085682ab9@nixpkgs.nixlore.dev>
In-Reply-To: <492492@nixpkgs.nixlore.dev>
References: <492492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492492/commits/69d085682ab9ca4f58449dc635ac6867c52c0c70
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libinput/default.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 2d474b660a1d..7da2a96338ca 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -9,7 +9,7 @@
   libevdev,
   mtdev,
   udev,
-  wacomSupport ? true,
+  wacomSupport ? stdenv.hostPlatform.isLinux,
   libwacom,
   documentationSupport ? false,
   doxygen,
@@ -26,6 +26,8 @@
   nixosTests,
   wayland-scanner,
   udevCheckHook,
+  epoll-shim,
+  libudev-devd,
 }:
 
 let
@@ -95,6 +97,9 @@ stdenv.mkDerivation rec {
       ]
     ))
   ]
+  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    epoll-shim
+  ]
   ++ lib.optionals wacomSupport [
     libwacom
   ]
@@ -106,9 +111,9 @@ stdenv.mkDerivation rec {
     wayland-scanner
   ];
 
-  propagatedBuildInputs = [
-    udev
-  ];
+  propagatedBuildInputs =
+    lib.optional stdenv.hostPlatform.isLinux udev
+    ++ lib.optional stdenv.hostPlatform.isFreeBSD libudev-devd;
 
   nativeCheckInputs = [
     check
@@ -122,6 +127,9 @@ stdenv.mkDerivation rec {
     (mkFlag wacomSupport "libwacom")
     "--sysconfdir=/etc"
     "--libexecdir=${placeholder "bin"}/libexec"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isBSD [
+    "-Depoll-dir=${epoll-shim}"
   ];
 
   doCheck = testsSupport && stdenv.hostPlatform == stdenv.buildPlatform;
@@ -152,7 +160,7 @@ stdenv.mkDerivation rec {
     mainProgram = "libinput";
     homepage = "https://www.freedesktop.org/wiki/Software/libinput/";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
     changelog = "https://gitlab.freedesktop.org/libinput/libinput/-/releases/${version}";
