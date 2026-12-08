From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-areca: 6.0.1 -> 8.3.29
Date: Tue, 08 Dec 2026 01:50:29 +0000
Message-ID: <599046.patch.e610130f064c@nixpkgs.nixlore.dev>
In-Reply-To: <599046@nixpkgs.nixlore.dev>
References: <599046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599046/commits/e610130f064c0d8d79b0c74de38fc38bac6a0cc5
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 39 ++++++++++++++++++++----
 1 file changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
index 549bc54ac4ad..be3bf75814d4 100644
--- a/pkgs/by-name/fc/fcitx5-areca/package.nix
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -5,24 +5,34 @@
   dbus,
   fcitx5,
   fetchFromGitHub,
-  fontconfig,
+  gdk-pixbuf,
   go,
+  gobject-introspection,
+  gtk4,
+  libei,
   libinput,
+  libportal,
   ninja,
   nix-update-script,
   pkg-config,
-  sdl3,
+  python3,
   udev,
+  wayland,
+  wayland-scanner,
+  wrapGAppsHook4,
 }:
+let
+  pythonEnv = python3.withPackages (ps: [ ps.pygobject3 ]);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-areca";
-  version = "6.0.1";
+  version = "8.3.29";
 
   src = fetchFromGitHub {
     owner = "xhkzeroone";
     repo = "ArecaIME";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ud7dwE912TN8z3CWtzuVxygYAB4xV5mBo83SyrUUt+0=";
+    hash = "sha256-tvXfcCsJ1cdQIVs9OkMbl69F47nETcla+qxFIMusW7E=";
     fetchSubmodules = true;
   };
 
@@ -30,20 +40,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  postPatch = ''
+    substituteInPlace data/areca-settings-launcher.in \
+      --replace-fail "exec python3" "exec ${lib.getExe pythonEnv}"
+  '';
+
   nativeBuildInputs = [
     cmake
     go
+    gobject-introspection
     ninja
     pkg-config
+    wayland-scanner
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     dbus
     fcitx5
-    fontconfig
+    gdk-pixbuf
+    gtk4
+    libei
     libinput
-    sdl3
+    libportal
     udev
+    wayland
   ];
 
   preConfigure = ''
@@ -56,6 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_BUILD_TYPE=Release"
   ];
 
+  dontWrapGApps = true;
+
+  postFixup = ''
+    wrapGApp $out/bin/areca-settings --prefix PATH : ${lib.makeBinPath [ fcitx5 ]}
+  '';
+
   doCheck = true;
 
   passthru.updateScript = nix-update-script { };
