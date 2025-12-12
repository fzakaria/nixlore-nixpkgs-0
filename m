From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xf86-input-wacom: rename from xf86_input_wacom to fit package naming conventions
Date: Fri, 12 Dec 2025 22:56:41 +0000
Message-ID: <470275.patch.20956b3a27a1@nixpkgs.nixlore.dev>
In-Reply-To: <470275@nixpkgs.nixlore.dev>
References: <470275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470275/commits/20956b3a27a1975f8faeb83c6497cb4c380ab877
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/wacom.nix |  8 +--
 nixos/modules/services/x11/xserver.nix        |  2 +-
 pkgs/by-name/xf/xf86-input-wacom/package.nix  | 69 +++++++++++++++++++
 pkgs/by-name/xf/xf86_input_wacom/package.nix  | 69 -------------------
 pkgs/kde/plasma/wacomtablet/default.nix       |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 77 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/xf/xf86-input-wacom/package.nix
 delete mode 100644 pkgs/by-name/xf/xf86_input_wacom/package.nix

diff --git a/nixos/modules/services/x11/hardware/wacom.nix b/nixos/modules/services/x11/hardware/wacom.nix
index 3707b7f41575..56959f3334e6 100644
--- a/nixos/modules/services/x11/hardware/wacom.nix
+++ b/nixos/modules/services/x11/hardware/wacom.nix
@@ -39,14 +39,14 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.xf86_input_wacom ]; # provides xsetwacom
+    environment.systemPackages = [ pkgs.xf86-input-wacom ]; # provides xsetwacom
 
-    services.xserver.modules = [ pkgs.xf86_input_wacom ];
+    services.xserver.modules = [ pkgs.xf86-input-wacom ];
 
-    services.udev.packages = [ pkgs.xf86_input_wacom ];
+    services.udev.packages = [ pkgs.xf86-input-wacom ];
 
     environment.etc."X11/xorg.conf.d/70-wacom.conf".source =
-      "${pkgs.xf86_input_wacom}/share/X11/xorg.conf.d/70-wacom.conf";
+      "${pkgs.xf86-input-wacom}/share/X11/xorg.conf.d/70-wacom.conf";
 
   };
 
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 517305daab25..33343b5b54fd 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -365,7 +365,7 @@ in
       modules = mkOption {
         type = types.listOf types.path;
         default = [ ];
-        example = literalExpression "[ pkgs.xf86_input_wacom ]";
+        example = literalExpression "[ pkgs.xf86-input-wacom ]";
         description = "Packages to be added to the module search path of the X server.";
       };
 
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
new file mode 100644
index 000000000000..d8c6060368b1
--- /dev/null
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  fetchFromGitHub,
+  xorgproto,
+  libX11,
+  libXext,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  ncurses,
+  pixman,
+  pkg-config,
+  udev,
+  udevCheckHook,
+  utilmacros,
+  xorgserver,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xf86-input-wacom";
+  version = "1.2.4";
+
+  src = fetchFromGitHub {
+    owner = "linuxwacom";
+    repo = "xf86-input-wacom";
+    rev = "xf86-input-wacom-${version}";
+    sha256 = "sha256-12m9PL28NnqIwNpGHOFqjJaNrzBaagdG3Sp/jSLpgkE=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    libX11
+    libXext
+    libXi
+    libXinerama
+    libXrandr
+    libXrender
+    ncurses
+    udev
+    utilmacros
+    pixman
+    xorgproto
+    xorgserver
+  ];
+
+  doInstallCheck = true;
+
+  configureFlags = [
+    "--with-xorg-module-dir=${placeholder "out"}/lib/xorg/modules"
+    "--with-sdkdir=${placeholder "out"}/include/xorg"
+    "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ moni ];
+    description = "Wacom digitizer driver for X11";
+    homepage = "https://linuxwacom.sourceforge.net";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux; # Probably, works with other unixes as well
+  };
+}
diff --git a/pkgs/by-name/xf/xf86_input_wacom/package.nix b/pkgs/by-name/xf/xf86_input_wacom/package.nix
deleted file mode 100644
index d8c6060368b1..000000000000
--- a/pkgs/by-name/xf/xf86_input_wacom/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  xorgproto,
-  libX11,
-  libXext,
-  libXi,
-  libXinerama,
-  libXrandr,
-  libXrender,
-  ncurses,
-  pixman,
-  pkg-config,
-  udev,
-  udevCheckHook,
-  utilmacros,
-  xorgserver,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xf86-input-wacom";
-  version = "1.2.4";
-
-  src = fetchFromGitHub {
-    owner = "linuxwacom";
-    repo = "xf86-input-wacom";
-    rev = "xf86-input-wacom-${version}";
-    sha256 = "sha256-12m9PL28NnqIwNpGHOFqjJaNrzBaagdG3Sp/jSLpgkE=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    libX11
-    libXext
-    libXi
-    libXinerama
-    libXrandr
-    libXrender
-    ncurses
-    udev
-    utilmacros
-    pixman
-    xorgproto
-    xorgserver
-  ];
-
-  doInstallCheck = true;
-
-  configureFlags = [
-    "--with-xorg-module-dir=${placeholder "out"}/lib/xorg/modules"
-    "--with-sdkdir=${placeholder "out"}/include/xorg"
-    "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
-  ];
-
-  meta = {
-    maintainers = with lib.maintainers; [ moni ];
-    description = "Wacom digitizer driver for X11";
-    homepage = "https://linuxwacom.sourceforge.net";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux; # Probably, works with other unixes as well
-  };
-}
diff --git a/pkgs/kde/plasma/wacomtablet/default.nix b/pkgs/kde/plasma/wacomtablet/default.nix
index c4482a689606..59f9cfe04906 100644
--- a/pkgs/kde/plasma/wacomtablet/default.nix
+++ b/pkgs/kde/plasma/wacomtablet/default.nix
@@ -2,7 +2,7 @@
   mkKdeDerivation,
   pkg-config,
   libwacom,
-  xf86_input_wacom,
+  xf86-input-wacom,
 }:
 mkKdeDerivation {
   pname = "wacomtablet";
@@ -10,7 +10,7 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     libwacom
-    xf86_input_wacom
+    xf86-input-wacom
   ];
   meta.mainProgram = "kde_wacom_tabletfinder";
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6889d161b128..11fa22d1e4ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1697,6 +1697,7 @@ mapAliases {
   xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
   xdragon = throw "'xdragon' has been renamed to/replaced by 'dragon-drop'"; # Converted to throw 2025-10-27
   xf86_input_cmt = xf86-input-cmt; # Added 2025-12-12
+  xf86_input_wacom = xf86-input-wacom; # Added 2025-12-12
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xflux-gui = throw "'xflux-gui' has been removed as it was unmaintained"; # Added 2025-08-22
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
