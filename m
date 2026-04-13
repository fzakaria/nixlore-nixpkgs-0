From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] evilwm: migrate to by-name
Date: Mon, 13 Apr 2026 14:27:16 +0000
Message-ID: <509588.patch.fee37c069cd9@nixpkgs.nixlore.dev>
In-Reply-To: <509588@nixpkgs.nixlore.dev>
References: <509588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509588/commits/fee37c069cd9b4bc7b03614fefdad19bc687c6f4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../window-managers/evilwm/default.nix        | 55 -------------------
 pkgs/by-name/ev/evilwm/package.nix            | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/evilwm/default.nix
 create mode 100644 pkgs/by-name/ev/evilwm/package.nix

diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
deleted file mode 100644
index 0aee1d84b74f..000000000000
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libx11,
-  libxext,
-  libxrandr,
-  libxrender,
-  xorgproto,
-  config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "evilwm";
-  version = "1.5";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchurl {
-    url = "https://www.6809.org.uk/evilwm/evilwm-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YQSFJBPm1QZpNh3K3aWiXTnisrDJWmOEAiyQWVeidA8=";
-  };
-
-  buildInputs = [
-    libx11
-    libxext
-    libxrandr
-    libxrender
-    xorgproto
-  ];
-
-  postPatch = ''
-    substituteInPlace ./Makefile \
-      --replace /usr $out \
-      --replace "CC = gcc" "#CC = gcc"
-  '';
-
-  # Allow users to set their own list of patches
-  patches = config.evilwm.patches or [ ];
-
-  meta = {
-    homepage = "http://www.6809.org.uk/evilwm/";
-    description = "Minimalist window manager for the X Window System";
-    license = {
-      shortName = "evilwm";
-      fullName = "Custom, inherited from aewm and 9wm";
-      url = "https://www.6809.org.uk/evilwm/";
-      free = true;
-    }; # like BSD/MIT, but Share-Alike'y; See README.
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-    mainProgram = "evilwm";
-  };
-})
diff --git a/pkgs/by-name/ev/evilwm/package.nix b/pkgs/by-name/ev/evilwm/package.nix
new file mode 100644
index 000000000000..0aee1d84b74f
--- /dev/null
+++ b/pkgs/by-name/ev/evilwm/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libx11,
+  libxext,
+  libxrandr,
+  libxrender,
+  xorgproto,
+  config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "evilwm";
+  version = "1.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://www.6809.org.uk/evilwm/evilwm-${finalAttrs.version}.tar.gz";
+    hash = "sha256-YQSFJBPm1QZpNh3K3aWiXTnisrDJWmOEAiyQWVeidA8=";
+  };
+
+  buildInputs = [
+    libx11
+    libxext
+    libxrandr
+    libxrender
+    xorgproto
+  ];
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace /usr $out \
+      --replace "CC = gcc" "#CC = gcc"
+  '';
+
+  # Allow users to set their own list of patches
+  patches = config.evilwm.patches or [ ];
+
+  meta = {
+    homepage = "http://www.6809.org.uk/evilwm/";
+    description = "Minimalist window manager for the X Window System";
+    license = {
+      shortName = "evilwm";
+      fullName = "Custom, inherited from aewm and 9wm";
+      url = "https://www.6809.org.uk/evilwm/";
+      free = true;
+    }; # like BSD/MIT, but Share-Alike'y; See README.
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+    mainProgram = "evilwm";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 191d69b1e3f1..0a320550f0b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8508,8 +8508,6 @@ with pkgs;
 
   drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { withWayland = true; };
 
-  evilwm = callPackage ../applications/window-managers/evilwm { };
-
   eclipses = recurseIntoAttrs (callPackage ../applications/editors/eclipse { });
 
   electrum = libsForQt5.callPackage ../applications/misc/electrum { };
