From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] gutenprint: move to by-name
Date: Thu, 21 Aug 2025 16:51:20 +0000
Message-ID: <435614.patch.634dd2f74375@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/634dd2f743756b6461f6f89dcb4b3ba880a27d49
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gutenprint/package.nix   | 82 ++++++++++++++++++++++++
 pkgs/misc/drivers/gutenprint/default.nix | 82 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 82 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/gu/gutenprint/package.nix
 delete mode 100644 pkgs/misc/drivers/gutenprint/default.nix

diff --git a/pkgs/by-name/gu/gutenprint/package.nix b/pkgs/by-name/gu/gutenprint/package.nix
new file mode 100644
index 000000000000..385e8491546c
--- /dev/null
+++ b/pkgs/by-name/gu/gutenprint/package.nix
@@ -0,0 +1,82 @@
+# this package was called gimp-print in the past
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  pkg-config,
+  ijs,
+  zlib,
+  gimp2Support ? false,
+  gimp,
+  cupsSupport ? true,
+  cups,
+  libusb1,
+  perl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gutenprint";
+  version = "5.3.5";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gimp-print/gutenprint-${version}.tar.xz";
+    hash = "sha256-9an0feKFMLGuIGnPvGR6mmQbruq+gJuw7ys+xblmjXA=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ]
+  ++ lib.optionals cupsSupport [
+    cups
+    perl
+  ]; # for cups-config
+  buildInputs = [
+    ijs
+    zlib
+  ]
+  ++ lib.optionals gimp2Support [
+    gimp.gtk
+    gimp
+  ]
+  ++ lib.optionals cupsSupport [
+    cups
+    libusb1
+    perl
+  ];
+
+  configureFlags = lib.optionals cupsSupport [
+    "--disable-static-genppd" # should be harmless on NixOS
+  ];
+
+  # FIXME: hacky because we modify generated configure, but I haven't found a better way.
+  # makeFlags doesn't change this everywhere (e.g. in cups-genppdupdate).
+  preConfigure =
+    lib.optionalString cupsSupport ''
+      sed -i \
+        -e "s,cups_conf_datadir=.*,cups_conf_datadir=\"$out/share/cups\",g" \
+        -e "s,cups_conf_serverbin=.*,cups_conf_serverbin=\"$out/lib/cups\",g" \
+        -e "s,cups_conf_serverroot=.*,cups_conf_serverroot=\"$out/etc/cups\",g" \
+        configure
+    ''
+    + lib.optionalString gimp2Support ''
+      sed -i \
+        -e "s,gimp2_plug_indir=.*,gimp2_plug_indir=\"$out/lib/gimp/${gimp.majorVersion}\",g" \
+        configure
+    '';
+
+  enableParallelBuilding = true;
+
+  # Testing is very, very long.
+  # doCheck = true;
+
+  meta = with lib; {
+    description = "Ghostscript and cups printer drivers";
+    homepage = "https://sourceforge.net/projects/gimp-print/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    isGutenprint = true;
+  };
+}
diff --git a/pkgs/misc/drivers/gutenprint/default.nix b/pkgs/misc/drivers/gutenprint/default.nix
deleted file mode 100644
index 385e8491546c..000000000000
--- a/pkgs/misc/drivers/gutenprint/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-# this package was called gimp-print in the past
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  pkg-config,
-  ijs,
-  zlib,
-  gimp2Support ? false,
-  gimp,
-  cupsSupport ? true,
-  cups,
-  libusb1,
-  perl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gutenprint";
-  version = "5.3.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gimp-print/gutenprint-${version}.tar.xz";
-    hash = "sha256-9an0feKFMLGuIGnPvGR6mmQbruq+gJuw7ys+xblmjXA=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-  ]
-  ++ lib.optionals cupsSupport [
-    cups
-    perl
-  ]; # for cups-config
-  buildInputs = [
-    ijs
-    zlib
-  ]
-  ++ lib.optionals gimp2Support [
-    gimp.gtk
-    gimp
-  ]
-  ++ lib.optionals cupsSupport [
-    cups
-    libusb1
-    perl
-  ];
-
-  configureFlags = lib.optionals cupsSupport [
-    "--disable-static-genppd" # should be harmless on NixOS
-  ];
-
-  # FIXME: hacky because we modify generated configure, but I haven't found a better way.
-  # makeFlags doesn't change this everywhere (e.g. in cups-genppdupdate).
-  preConfigure =
-    lib.optionalString cupsSupport ''
-      sed -i \
-        -e "s,cups_conf_datadir=.*,cups_conf_datadir=\"$out/share/cups\",g" \
-        -e "s,cups_conf_serverbin=.*,cups_conf_serverbin=\"$out/lib/cups\",g" \
-        -e "s,cups_conf_serverroot=.*,cups_conf_serverroot=\"$out/etc/cups\",g" \
-        configure
-    ''
-    + lib.optionalString gimp2Support ''
-      sed -i \
-        -e "s,gimp2_plug_indir=.*,gimp2_plug_indir=\"$out/lib/gimp/${gimp.majorVersion}\",g" \
-        configure
-    '';
-
-  enableParallelBuilding = true;
-
-  # Testing is very, very long.
-  # doCheck = true;
-
-  meta = with lib; {
-    description = "Ghostscript and cups printer drivers";
-    homepage = "https://sourceforge.net/projects/gimp-print/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    isGutenprint = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4af2803115eb..712827fb410f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15320,8 +15320,6 @@ with pkgs;
     withNonfreeDb = true;
   };
 
-  gutenprint = callPackage ../misc/drivers/gutenprint { };
-
   dcp375cwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp375cw { }).driver;
 
   dcp375cw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp375cw { }).cupswrapper;
