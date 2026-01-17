From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] hamlib_{3,4}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:20 +0000
Message-ID: <480855.patch.b36cb0cac592@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/b36cb0cac592be4c7eff62986b52690933b88cdb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ha/hamlib_3/package.nix          | 84 +++++++++++++++++++
 pkgs/by-name/ha/hamlib_4/package.nix          | 84 +++++++++++++++++++
 pkgs/development/libraries/hamlib/4.nix       | 84 -------------------
 pkgs/development/libraries/hamlib/default.nix | 84 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 168 insertions(+), 170 deletions(-)
 create mode 100644 pkgs/by-name/ha/hamlib_3/package.nix
 create mode 100644 pkgs/by-name/ha/hamlib_4/package.nix
 delete mode 100644 pkgs/development/libraries/hamlib/4.nix
 delete mode 100644 pkgs/development/libraries/hamlib/default.nix

diff --git a/pkgs/by-name/ha/hamlib_3/package.nix b/pkgs/by-name/ha/hamlib_3/package.nix
new file mode 100644
index 000000000000..a2fce7b8511e
--- /dev/null
+++ b/pkgs/by-name/ha/hamlib_3/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  swig,
+  gd,
+  ncurses,
+  python311,
+  libxml2,
+  tcl,
+  libusb-compat-0_1,
+  pkg-config,
+  boost,
+  libtool,
+  pythonBindings ? true,
+  tclBindings ? true,
+  perlBindings ? stdenv.buildPlatform == stdenv.hostPlatform,
+  buildPackages,
+}:
+let
+  python3 = python311; # needs distutils and imp
+in
+stdenv.mkDerivation rec {
+  pname = "hamlib";
+  version = "3.3";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";
+  };
+
+  strictDeps = true;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    swig
+    pkg-config
+    libtool
+  ]
+  ++ lib.optionals pythonBindings [ python3 ]
+  ++ lib.optionals tclBindings [ tcl ]
+  ++ lib.optionals perlBindings [ perl ];
+
+  buildInputs = [
+    gd
+    libxml2
+    libusb-compat-0_1
+    boost
+  ]
+  ++ lib.optionals pythonBindings [
+    python3
+    ncurses
+  ]
+  ++ lib.optionals tclBindings [ tcl ];
+
+  configureFlags = [
+    "CC_FOR_BUILD=${stdenv.cc.targetPrefix}cc"
+  ]
+  ++ lib.optionals perlBindings [ "--with-perl-binding" ]
+  ++ lib.optionals tclBindings [
+    "--with-tcl-binding"
+    "--with-tcl=${tcl}/lib/"
+  ]
+  ++ lib.optionals pythonBindings [ "--with-python-binding" ];
+
+  meta = {
+    description = "Runtime library to control radio transceivers and receivers";
+    longDescription = ''
+      Hamlib provides a standardized programming interface that applications
+      can use to send the appropriate commands to a radio.
+
+      Also included in the package is a simple radio control program 'rigctl',
+      which lets one control a radio transceiver or receiver, either from
+      command line interface or in a text-oriented interactive interface.
+    '';
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    homepage = "https://hamlib.sourceforge.net";
+    maintainers = with lib.maintainers; [ relrod ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
new file mode 100644
index 000000000000..087fab80f324
--- /dev/null
+++ b/pkgs/by-name/ha/hamlib_4/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  swig,
+  gd,
+  ncurses,
+  python311,
+  libxml2,
+  tcl,
+  libusb-compat-0_1,
+  pkg-config,
+  boost,
+  libtool,
+  pythonBindings ? true,
+  tclBindings ? true,
+  perlBindings ? stdenv.buildPlatform == stdenv.hostPlatform,
+  buildPackages,
+}:
+let
+  python3 = python311; # needs distutils and imp
+in
+stdenv.mkDerivation rec {
+  pname = "hamlib";
+  version = "4.6.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/hamlib/hamlib-${version}.tar.gz";
+    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
+  };
+
+  strictDeps = true;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    swig
+    pkg-config
+    libtool
+  ]
+  ++ lib.optionals pythonBindings [ python3 ]
+  ++ lib.optionals tclBindings [ tcl ]
+  ++ lib.optionals perlBindings [ perl ];
+
+  buildInputs = [
+    gd
+    libxml2
+    libusb-compat-0_1
+    boost
+  ]
+  ++ lib.optionals pythonBindings [
+    python3
+    ncurses
+  ]
+  ++ lib.optionals tclBindings [ tcl ];
+
+  configureFlags = [
+    "CC_FOR_BUILD=${stdenv.cc.targetPrefix}cc"
+  ]
+  ++ lib.optionals perlBindings [ "--with-perl-binding" ]
+  ++ lib.optionals tclBindings [
+    "--with-tcl-binding"
+    "--with-tcl=${tcl}/lib/"
+  ]
+  ++ lib.optionals pythonBindings [ "--with-python-binding" ];
+
+  meta = {
+    description = "Runtime library to control radio transceivers and receivers";
+    longDescription = ''
+      Hamlib provides a standardized programming interface that applications
+      can use to send the appropriate commands to a radio.
+
+      Also included in the package is a simple radio control program 'rigctl',
+      which lets one control a radio transceiver or receiver, either from
+      command line interface or in a text-oriented interactive interface.
+    '';
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    homepage = "https://hamlib.sourceforge.net";
+    maintainers = with lib.maintainers; [ relrod ];
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/development/libraries/hamlib/4.nix b/pkgs/development/libraries/hamlib/4.nix
deleted file mode 100644
index 087fab80f324..000000000000
--- a/pkgs/development/libraries/hamlib/4.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  swig,
-  gd,
-  ncurses,
-  python311,
-  libxml2,
-  tcl,
-  libusb-compat-0_1,
-  pkg-config,
-  boost,
-  libtool,
-  pythonBindings ? true,
-  tclBindings ? true,
-  perlBindings ? stdenv.buildPlatform == stdenv.hostPlatform,
-  buildPackages,
-}:
-let
-  python3 = python311; # needs distutils and imp
-in
-stdenv.mkDerivation rec {
-  pname = "hamlib";
-  version = "4.6.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/hamlib/hamlib-${version}.tar.gz";
-    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
-  };
-
-  strictDeps = true;
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    swig
-    pkg-config
-    libtool
-  ]
-  ++ lib.optionals pythonBindings [ python3 ]
-  ++ lib.optionals tclBindings [ tcl ]
-  ++ lib.optionals perlBindings [ perl ];
-
-  buildInputs = [
-    gd
-    libxml2
-    libusb-compat-0_1
-    boost
-  ]
-  ++ lib.optionals pythonBindings [
-    python3
-    ncurses
-  ]
-  ++ lib.optionals tclBindings [ tcl ];
-
-  configureFlags = [
-    "CC_FOR_BUILD=${stdenv.cc.targetPrefix}cc"
-  ]
-  ++ lib.optionals perlBindings [ "--with-perl-binding" ]
-  ++ lib.optionals tclBindings [
-    "--with-tcl-binding"
-    "--with-tcl=${tcl}/lib/"
-  ]
-  ++ lib.optionals pythonBindings [ "--with-python-binding" ];
-
-  meta = {
-    description = "Runtime library to control radio transceivers and receivers";
-    longDescription = ''
-      Hamlib provides a standardized programming interface that applications
-      can use to send the appropriate commands to a radio.
-
-      Also included in the package is a simple radio control program 'rigctl',
-      which lets one control a radio transceiver or receiver, either from
-      command line interface or in a text-oriented interactive interface.
-    '';
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    homepage = "https://hamlib.sourceforge.net";
-    maintainers = with lib.maintainers; [ relrod ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/development/libraries/hamlib/default.nix b/pkgs/development/libraries/hamlib/default.nix
deleted file mode 100644
index a2fce7b8511e..000000000000
--- a/pkgs/development/libraries/hamlib/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  swig,
-  gd,
-  ncurses,
-  python311,
-  libxml2,
-  tcl,
-  libusb-compat-0_1,
-  pkg-config,
-  boost,
-  libtool,
-  pythonBindings ? true,
-  tclBindings ? true,
-  perlBindings ? stdenv.buildPlatform == stdenv.hostPlatform,
-  buildPackages,
-}:
-let
-  python3 = python311; # needs distutils and imp
-in
-stdenv.mkDerivation rec {
-  pname = "hamlib";
-  version = "3.3";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "10788mgrhbc57zpzakcxv5aqnr2819pcshml6fbh8zvnkja562y9";
-  };
-
-  strictDeps = true;
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    swig
-    pkg-config
-    libtool
-  ]
-  ++ lib.optionals pythonBindings [ python3 ]
-  ++ lib.optionals tclBindings [ tcl ]
-  ++ lib.optionals perlBindings [ perl ];
-
-  buildInputs = [
-    gd
-    libxml2
-    libusb-compat-0_1
-    boost
-  ]
-  ++ lib.optionals pythonBindings [
-    python3
-    ncurses
-  ]
-  ++ lib.optionals tclBindings [ tcl ];
-
-  configureFlags = [
-    "CC_FOR_BUILD=${stdenv.cc.targetPrefix}cc"
-  ]
-  ++ lib.optionals perlBindings [ "--with-perl-binding" ]
-  ++ lib.optionals tclBindings [
-    "--with-tcl-binding"
-    "--with-tcl=${tcl}/lib/"
-  ]
-  ++ lib.optionals pythonBindings [ "--with-python-binding" ];
-
-  meta = {
-    description = "Runtime library to control radio transceivers and receivers";
-    longDescription = ''
-      Hamlib provides a standardized programming interface that applications
-      can use to send the appropriate commands to a radio.
-
-      Also included in the package is a simple radio control program 'rigctl',
-      which lets one control a radio transceiver or receiver, either from
-      command line interface or in a text-oriented interactive interface.
-    '';
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    homepage = "https://hamlib.sourceforge.net";
-    maintainers = with lib.maintainers; [ relrod ];
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 141ac8b3216f..cbfe1d0f2057 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7015,8 +7015,6 @@ with pkgs;
   gwenhywfar = callPackage ../development/libraries/aqbanking/gwenhywfar.nix { };
 
   hamlib = hamlib_3;
-  hamlib_3 = callPackage ../development/libraries/hamlib { };
-  hamlib_4 = callPackage ../development/libraries/hamlib/4.nix { };
 
   heimdal = callPackage ../development/libraries/kerberos/heimdal.nix { };
 
