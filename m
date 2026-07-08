From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] putty: migrate to by-name
Date: Wed, 08 Jul 2026 20:36:41 +0000
Message-ID: <539712.patch.554a9e5a74f4@nixpkgs.nixlore.dev>
In-Reply-To: <539712@nixpkgs.nixlore.dev>
References: <539712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539712/commits/554a9e5a74f4b4edf7f430715470cff4e1c737ad
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/putty/default.nix       | 85 -------------------
 pkgs/by-name/pu/putty/package.nix             | 85 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 85 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/networking/remote/putty/default.nix
 create mode 100644 pkgs/by-name/pu/putty/package.nix

diff --git a/pkgs/applications/networking/remote/putty/default.nix b/pkgs/applications/networking/remote/putty/default.nix
deleted file mode 100644
index b16fe3a027ab..000000000000
--- a/pkgs/applications/networking/remote/putty/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  cmake,
-  perl,
-  pkg-config,
-  gtk3,
-  gtk3-x11,
-  ncurses,
-  copyDesktopItems,
-  makeDesktopItem,
-}:
-
-let
-  gtk3' = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.84";
-  pname = "putty";
-
-  src = fetchurl {
-    urls = [
-      "https://the.earth.li/~sgtatham/putty/${finalAttrs.version}/putty-${finalAttrs.version}.tar.gz"
-      "ftp://ftp.wayne.edu/putty/putty-website-mirror/${finalAttrs.version}/putty-${finalAttrs.version}.tar.gz"
-    ];
-    hash = "sha256-BgV4Yq4Zjx29IZ0MdJMIDVn2BhlLtQVsVJ40KqAbaf4=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    cmake
-    perl
-    pkg-config
-    copyDesktopItems
-  ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isUnix [
-    gtk3'
-    ncurses
-  ];
-  enableParallelBuilding = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "PuTTY SSH Client";
-      exec = "putty";
-      icon = "putty";
-      desktopName = "PuTTY";
-      comment = "Connect to an SSH server with PuTTY";
-      categories = [
-        "GTK"
-        "Network"
-      ];
-    })
-    (makeDesktopItem {
-      name = "PuTTY Terminal Emulator";
-      exec = "pterm";
-      icon = "pterm";
-      desktopName = "Pterm";
-      comment = "Start a PuTTY terminal session";
-      categories = [
-        "GTK"
-        "System"
-        "Utility"
-        "TerminalEmulator"
-      ];
-    })
-  ];
-
-  meta = {
-    maintainers = with lib.maintainers; [ aprl ];
-    description = "Free Telnet/SSH Client";
-    longDescription = ''
-      PuTTY is a free implementation of Telnet and SSH for Windows and Unix
-      platforms, along with an xterm terminal emulator.
-      It is written and maintained primarily by Simon Tatham.
-    '';
-    homepage = "https://www.chiark.greenend.org.uk/~sgtatham/putty/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-})
diff --git a/pkgs/by-name/pu/putty/package.nix b/pkgs/by-name/pu/putty/package.nix
new file mode 100644
index 000000000000..b16fe3a027ab
--- /dev/null
+++ b/pkgs/by-name/pu/putty/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  perl,
+  pkg-config,
+  gtk3,
+  gtk3-x11,
+  ncurses,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+let
+  gtk3' = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.84";
+  pname = "putty";
+
+  src = fetchurl {
+    urls = [
+      "https://the.earth.li/~sgtatham/putty/${finalAttrs.version}/putty-${finalAttrs.version}.tar.gz"
+      "ftp://ftp.wayne.edu/putty/putty-website-mirror/${finalAttrs.version}/putty-${finalAttrs.version}.tar.gz"
+    ];
+    hash = "sha256-BgV4Yq4Zjx29IZ0MdJMIDVn2BhlLtQVsVJ40KqAbaf4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+    copyDesktopItems
+  ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isUnix [
+    gtk3'
+    ncurses
+  ];
+  enableParallelBuilding = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "PuTTY SSH Client";
+      exec = "putty";
+      icon = "putty";
+      desktopName = "PuTTY";
+      comment = "Connect to an SSH server with PuTTY";
+      categories = [
+        "GTK"
+        "Network"
+      ];
+    })
+    (makeDesktopItem {
+      name = "PuTTY Terminal Emulator";
+      exec = "pterm";
+      icon = "pterm";
+      desktopName = "Pterm";
+      comment = "Start a PuTTY terminal session";
+      categories = [
+        "GTK"
+        "System"
+        "Utility"
+        "TerminalEmulator"
+      ];
+    })
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ aprl ];
+    description = "Free Telnet/SSH Client";
+    longDescription = ''
+      PuTTY is a free implementation of Telnet and SSH for Windows and Unix
+      platforms, along with an xterm terminal emulator.
+      It is written and maintained primarily by Simon Tatham.
+    '';
+    homepage = "https://www.chiark.greenend.org.uk/~sgtatham/putty/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8116cf0c11d4..da0af6df55bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10927,8 +10927,6 @@ with pkgs;
 
   pwntools = with python3Packages; toPythonApplication pwntools;
 
-  putty = callPackage ../applications/networking/remote/putty { };
-
   qmasterpassword-wayland = qmasterpassword.override {
     x11Support = false;
     waylandSupport = true;
