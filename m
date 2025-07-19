From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgpod: move to pkgs/by-name
Date: Sat, 19 Jul 2025 03:40:29 +0000
Message-ID: <426565.patch.0d0c9f42aa21@nixpkgs.nixlore.dev>
In-Reply-To: <426565@nixpkgs.nixlore.dev>
References: <426565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426565/commits/0d0c9f42aa2150773b9e1dac548da4b615fdbb66
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgpod/package.nix           | 106 ++++++++++++++++++
 .../development/libraries/libgpod/default.nix | 106 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 3 files changed, 107 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/li/libgpod/package.nix
 delete mode 100644 pkgs/development/libraries/libgpod/default.nix

diff --git a/pkgs/by-name/li/libgpod/package.nix b/pkgs/by-name/li/libgpod/package.nix
new file mode 100644
index 000000000000..87f00bb23df2
--- /dev/null
+++ b/pkgs/by-name/li/libgpod/package.nix
@@ -0,0 +1,106 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  perlPackages,
+  intltool,
+  autoreconfHook,
+  pkg-config,
+  glib,
+  libxml2,
+  sqlite,
+  sg3_utils,
+  gdk-pixbuf,
+  taglib,
+  libimobiledevice,
+  monoSupport ? false,
+  mono,
+  udevCheckHook,
+  gtk-sharp-2_0,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libgpod";
+  version = "0.8.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gtkpod/libgpod-${version}.tar.bz2";
+    hash = "sha256-Y4p5WdBOlfHmKrrQK9M3AuTo3++YSFrH2dUDlcN+lV0=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    (fetchpatch {
+      name = "libplist-2.3.0-compatibility.patch";
+      url = "https://sourceforge.net/p/gtkpod/patches/48/attachment/libplist-2.3.0-compatibility.patch";
+      hash = "sha256-aVkuYE1N/jdEhVhiXEVhApvOC+8csIMMpP20rAJwEVQ=";
+    })
+  ];
+
+  postPatch = ''
+    # support libplist 2.2
+    substituteInPlace configure.ac --replace 'libplist >= 1.0' 'libplist-2.0 >= 2.2'
+  '';
+
+  preAutoreconf = ''
+    gettextize --force --copy
+    intltoolize --force --copy
+  '';
+
+  configureFlags = [
+    "--without-hal"
+    "--enable-udev"
+    "--with-udev-dir=${placeholder "out"}/lib/udev"
+  ] ++ lib.optionals monoSupport [ "--with-mono" ];
+
+  dontStrip = monoSupport;
+
+  nativeBuildInputs =
+    [
+      autoreconfHook
+      intltool
+      pkg-config
+      udevCheckHook
+    ]
+    ++ (with perlPackages; [
+      perl
+      XMLParser
+    ])
+    ++ lib.optional monoSupport mono;
+
+  buildInputs = [
+    libxml2
+    sg3_utils
+    sqlite
+    taglib
+  ] ++ lib.optional monoSupport gtk-sharp-2_0;
+
+  propagatedBuildInputs = [
+    gdk-pixbuf
+    glib
+    libimobiledevice
+  ];
+
+  doInstallCheck = true;
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=implicit-int"
+      "-Wno-error=incompatible-pointer-types"
+    ];
+  };
+
+  meta = with lib; {
+    homepage = "https://sourceforge.net/projects/gtkpod/";
+    description = "Library used by gtkpod to access the contents of an ipod";
+    mainProgram = "ipod-read-sysinfo-extended";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
deleted file mode 100644
index 87f00bb23df2..000000000000
--- a/pkgs/development/libraries/libgpod/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  perlPackages,
-  intltool,
-  autoreconfHook,
-  pkg-config,
-  glib,
-  libxml2,
-  sqlite,
-  sg3_utils,
-  gdk-pixbuf,
-  taglib,
-  libimobiledevice,
-  monoSupport ? false,
-  mono,
-  udevCheckHook,
-  gtk-sharp-2_0,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgpod";
-  version = "0.8.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gtkpod/libgpod-${version}.tar.bz2";
-    hash = "sha256-Y4p5WdBOlfHmKrrQK9M3AuTo3++YSFrH2dUDlcN+lV0=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  patches = [
-    (fetchpatch {
-      name = "libplist-2.3.0-compatibility.patch";
-      url = "https://sourceforge.net/p/gtkpod/patches/48/attachment/libplist-2.3.0-compatibility.patch";
-      hash = "sha256-aVkuYE1N/jdEhVhiXEVhApvOC+8csIMMpP20rAJwEVQ=";
-    })
-  ];
-
-  postPatch = ''
-    # support libplist 2.2
-    substituteInPlace configure.ac --replace 'libplist >= 1.0' 'libplist-2.0 >= 2.2'
-  '';
-
-  preAutoreconf = ''
-    gettextize --force --copy
-    intltoolize --force --copy
-  '';
-
-  configureFlags = [
-    "--without-hal"
-    "--enable-udev"
-    "--with-udev-dir=${placeholder "out"}/lib/udev"
-  ] ++ lib.optionals monoSupport [ "--with-mono" ];
-
-  dontStrip = monoSupport;
-
-  nativeBuildInputs =
-    [
-      autoreconfHook
-      intltool
-      pkg-config
-      udevCheckHook
-    ]
-    ++ (with perlPackages; [
-      perl
-      XMLParser
-    ])
-    ++ lib.optional monoSupport mono;
-
-  buildInputs = [
-    libxml2
-    sg3_utils
-    sqlite
-    taglib
-  ] ++ lib.optional monoSupport gtk-sharp-2_0;
-
-  propagatedBuildInputs = [
-    gdk-pixbuf
-    glib
-    libimobiledevice
-  ];
-
-  doInstallCheck = true;
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=implicit-int"
-      "-Wno-error=incompatible-pointer-types"
-    ];
-  };
-
-  meta = with lib; {
-    homepage = "https://sourceforge.net/projects/gtkpod/";
-    description = "Library used by gtkpod to access the contents of an ipod";
-    mainProgram = "ipod-read-sysinfo-extended";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ada05947688f..819fa06dc2fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8619,7 +8619,7 @@ with pkgs;
     genPosixLockObjOnly = true;
   };
 
-  libgpod = callPackage ../development/libraries/libgpod {
+  libgpod = callPackage ../by-name/li/libgpod/package.nix {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
