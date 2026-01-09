From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xcbutilxrm: move to by-name
Date: Fri, 09 Jan 2026 18:49:12 +0000
Message-ID: <478489.patch.bd5474f69018@nixpkgs.nixlore.dev>
In-Reply-To: <478489@nixpkgs.nixlore.dev>
References: <478489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478489/commits/bd5474f6901887d0dc50eb906f02a79de4197c40
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcbutilxrm/package.nix | 40 ++++++++++++++++++++++++++
 pkgs/servers/x11/xorg/xcb-util-xrm.nix | 40 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/xc/xcbutilxrm/package.nix
 delete mode 100644 pkgs/servers/x11/xorg/xcb-util-xrm.nix

diff --git a/pkgs/by-name/xc/xcbutilxrm/package.nix b/pkgs/by-name/xc/xcbutilxrm/package.nix
new file mode 100644
index 000000000000..e5a8b0694242
--- /dev/null
+++ b/pkgs/by-name/xc/xcbutilxrm/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  m4,
+  libxcb,
+  xcbutil,
+  libX11,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.3";
+  pname = "xcb-util-xrm";
+
+  src = fetchurl {
+    url = "https://github.com/Airblader/xcb-util-xrm/releases/download/v${version}/${pname}-${version}.tar.bz2";
+    sha256 = "118cj1ybw86pgw0l5whn9vbg5n5b0ijcpx295mwahzi004vz671h";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    m4
+  ];
+  doCheck = true;
+  buildInputs = [
+    libxcb
+    xcbutil
+    libX11
+  ];
+
+  meta = {
+    description = "XCB utility functions for the X resource manager";
+    homepage = "https://github.com/Airblader/xcb-util-xrm";
+    license = lib.licenses.mit; # X11 variant
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/servers/x11/xorg/xcb-util-xrm.nix b/pkgs/servers/x11/xorg/xcb-util-xrm.nix
deleted file mode 100644
index e5a8b0694242..000000000000
--- a/pkgs/servers/x11/xorg/xcb-util-xrm.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  m4,
-  libxcb,
-  xcbutil,
-  libX11,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.3";
-  pname = "xcb-util-xrm";
-
-  src = fetchurl {
-    url = "https://github.com/Airblader/xcb-util-xrm/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    sha256 = "118cj1ybw86pgw0l5whn9vbg5n5b0ijcpx295mwahzi004vz671h";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    m4
-  ];
-  doCheck = true;
-  buildInputs = [
-    libxcb
-    xcbutil
-    libX11
-  ];
-
-  meta = {
-    description = "XCB utility functions for the X resource manager";
-    homepage = "https://github.com/Airblader/xcb-util-xrm";
-    license = lib.licenses.mit; # X11 variant
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f64fe70796bc..e704db93c5e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8421,8 +8421,6 @@ with pkgs;
   xcb-util-cursor = xorg.xcbutilcursor;
   xcb-util-cursor-HEAD = callPackage ../development/libraries/xcb-util-cursor/HEAD.nix { };
 
-  xcbutilxrm = callPackage ../servers/x11/xorg/xcb-util-xrm.nix { };
-
   xgboostWithCuda = xgboost.override { cudaSupport = true; };
 
   zlib = callPackage ../development/libraries/zlib {
