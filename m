From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] gtk-sharp-{2,3}_0: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:16 +0000
Message-ID: <480855.patch.32555b0f3a64@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/32555b0f3a64c2cdef8612b0304851a93f2eb9ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gt/gtk-sharp-2_0/builder.sh      |  9 ++
 pkgs/by-name/gt/gtk-sharp-2_0/package.nix     | 83 +++++++++++++++++++
 pkgs/by-name/gt/gtk-sharp-3_0/builder.sh      |  9 ++
 pkgs/by-name/gt/gtk-sharp-3_0/package.nix     | 63 ++++++++++++++
 pkgs/development/libraries/gtk-sharp/2.0.nix  | 83 -------------------
 pkgs/development/libraries/gtk-sharp/3.0.nix  | 63 --------------
 .../libraries/gtk-sharp/builder.sh            |  9 --
 pkgs/top-level/all-packages.nix               |  4 -
 8 files changed, 164 insertions(+), 159 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtk-sharp-2_0/builder.sh
 create mode 100644 pkgs/by-name/gt/gtk-sharp-2_0/package.nix
 create mode 100644 pkgs/by-name/gt/gtk-sharp-3_0/builder.sh
 create mode 100644 pkgs/by-name/gt/gtk-sharp-3_0/package.nix
 delete mode 100644 pkgs/development/libraries/gtk-sharp/2.0.nix
 delete mode 100644 pkgs/development/libraries/gtk-sharp/3.0.nix
 delete mode 100644 pkgs/development/libraries/gtk-sharp/builder.sh

diff --git a/pkgs/by-name/gt/gtk-sharp-2_0/builder.sh b/pkgs/by-name/gt/gtk-sharp-2_0/builder.sh
new file mode 100644
index 000000000000..946b65d98a58
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-sharp-2_0/builder.sh
@@ -0,0 +1,9 @@
+genericBuild
+
+# !!! hack
+export ALL_INPUTS="$out $pkgs"
+
+find $out -name "*.dll.config" | while read configFile; do
+    echo "modifying config file $configFile"
+    $monoDLLFixer "$configFile"
+done
diff --git a/pkgs/by-name/gt/gtk-sharp-2_0/package.nix b/pkgs/by-name/gt/gtk-sharp-2_0/package.nix
new file mode 100644
index 000000000000..9034d06c3217
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-sharp-2_0/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  mono,
+  glib,
+  pango,
+  gtk2,
+  libxml2,
+  monoDLLFixer,
+  autoconf,
+  automake,
+  libtool,
+  which,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk-sharp";
+  version = "2.12.45";
+
+  builder = ./builder.sh;
+  src = fetchFromGitHub {
+    owner = "mono";
+    repo = "gtk-sharp";
+    rev = version;
+    sha256 = "1vy6yfwkfv6bb45bzf4g6dayiqkvqqvlr02rsnhd10793hlpqlgg";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://projects.archlinux.de/svntogit/packages.git/plain/trunk/gtk-sharp2-2.12.12-gtkrange.patch?h=packages/gtk-sharp-2";
+      sha256 = "bjx+OfgWnN8SO82p8G7pbGuxJ9EeQxMLeHnrtEm8RV8=";
+    })
+  ];
+
+  postInstall = ''
+    pushd $out/bin
+    for f in gapi2-*
+    do
+      substituteInPlace $f --replace mono ${mono}/bin/mono
+    done
+    popd
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    automake
+    libtool
+    which
+  ];
+
+  buildInputs = [
+    mono
+    glib
+    pango
+    gtk2
+    libxml2
+  ];
+
+  preConfigure = ''
+    ./bootstrap-${lib.versions.majorMinor version}
+  '';
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
+
+  dontStrip = true;
+
+  inherit monoDLLFixer;
+
+  passthru = {
+    gtk = gtk2;
+  };
+
+  meta = {
+    description = "Graphical User Interface Toolkit for mono and .Net";
+    homepage = "https://www.mono-project.com/docs/gui/gtksharp";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/by-name/gt/gtk-sharp-3_0/builder.sh b/pkgs/by-name/gt/gtk-sharp-3_0/builder.sh
new file mode 100644
index 000000000000..946b65d98a58
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-sharp-3_0/builder.sh
@@ -0,0 +1,9 @@
+genericBuild
+
+# !!! hack
+export ALL_INPUTS="$out $pkgs"
+
+find $out -name "*.dll.config" | while read configFile; do
+    echo "modifying config file $configFile"
+    $monoDLLFixer "$configFile"
+done
diff --git a/pkgs/by-name/gt/gtk-sharp-3_0/package.nix b/pkgs/by-name/gt/gtk-sharp-3_0/package.nix
new file mode 100644
index 000000000000..89121db3b5d4
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-sharp-3_0/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  mono,
+  glib,
+  pango,
+  gtk3,
+  libxml2,
+  monoDLLFixer,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk-sharp";
+  version = "2.99.3";
+
+  builder = ./builder.sh;
+  src = fetchurl {
+    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    sha256 = "18n3l9zcldyvn4lwi8izd62307mkhz873039nl6awrv285qzah34";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    mono
+    glib
+    pango
+    gtk3
+    libxml2
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
+  patches = [
+    # Fixes MONO_PROFILE_ENTER_LEAVE undeclared when compiling against newer versions of mono.
+    # @see https://github.com/mono/gtk-sharp/pull/266
+    (fetchpatch {
+      name = "MONO_PROFILE_ENTER_LEAVE.patch";
+      url = "https://github.com/mono/gtk-sharp/commit/401df51bc461de93c1a78b6a7a0d5adc63cf186c.patch";
+      sha256 = "0hrkcr5a7wkixnyp60v4d6j3arsb63h54rd30lc5ajfjb3p92kcf";
+    })
+    # @see https://github.com/mono/gtk-sharp/pull/263
+    (fetchpatch {
+      name = "disambiguate_Gtk.Range.patch";
+      url = "https://github.com/mono/gtk-sharp/commit/a00552ad68ae349e89e440dca21b86dbd6bccd30.patch";
+      sha256 = "1ylplr9g9x7ybsgrydsgr6p3g7w6i46yng1hnl3afgn4vj45rag2";
+    })
+  ];
+
+  dontStrip = true;
+
+  inherit monoDLLFixer;
+
+  passthru = {
+    inherit gtk3;
+  };
+
+  meta = {
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/gtk-sharp/2.0.nix b/pkgs/development/libraries/gtk-sharp/2.0.nix
deleted file mode 100644
index 9034d06c3217..000000000000
--- a/pkgs/development/libraries/gtk-sharp/2.0.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  mono,
-  glib,
-  pango,
-  gtk2,
-  libxml2,
-  monoDLLFixer,
-  autoconf,
-  automake,
-  libtool,
-  which,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtk-sharp";
-  version = "2.12.45";
-
-  builder = ./builder.sh;
-  src = fetchFromGitHub {
-    owner = "mono";
-    repo = "gtk-sharp";
-    rev = version;
-    sha256 = "1vy6yfwkfv6bb45bzf4g6dayiqkvqqvlr02rsnhd10793hlpqlgg";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://projects.archlinux.de/svntogit/packages.git/plain/trunk/gtk-sharp2-2.12.12-gtkrange.patch?h=packages/gtk-sharp-2";
-      sha256 = "bjx+OfgWnN8SO82p8G7pbGuxJ9EeQxMLeHnrtEm8RV8=";
-    })
-  ];
-
-  postInstall = ''
-    pushd $out/bin
-    for f in gapi2-*
-    do
-      substituteInPlace $f --replace mono ${mono}/bin/mono
-    done
-    popd
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-    libtool
-    which
-  ];
-
-  buildInputs = [
-    mono
-    glib
-    pango
-    gtk2
-    libxml2
-  ];
-
-  preConfigure = ''
-    ./bootstrap-${lib.versions.majorMinor version}
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
-
-  dontStrip = true;
-
-  inherit monoDLLFixer;
-
-  passthru = {
-    gtk = gtk2;
-  };
-
-  meta = {
-    description = "Graphical User Interface Toolkit for mono and .Net";
-    homepage = "https://www.mono-project.com/docs/gui/gtksharp";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2;
-  };
-}
diff --git a/pkgs/development/libraries/gtk-sharp/3.0.nix b/pkgs/development/libraries/gtk-sharp/3.0.nix
deleted file mode 100644
index 89121db3b5d4..000000000000
--- a/pkgs/development/libraries/gtk-sharp/3.0.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  mono,
-  glib,
-  pango,
-  gtk3,
-  libxml2,
-  monoDLLFixer,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtk-sharp";
-  version = "2.99.3";
-
-  builder = ./builder.sh;
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "18n3l9zcldyvn4lwi8izd62307mkhz873039nl6awrv285qzah34";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    mono
-    glib
-    pango
-    gtk3
-    libxml2
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-
-  patches = [
-    # Fixes MONO_PROFILE_ENTER_LEAVE undeclared when compiling against newer versions of mono.
-    # @see https://github.com/mono/gtk-sharp/pull/266
-    (fetchpatch {
-      name = "MONO_PROFILE_ENTER_LEAVE.patch";
-      url = "https://github.com/mono/gtk-sharp/commit/401df51bc461de93c1a78b6a7a0d5adc63cf186c.patch";
-      sha256 = "0hrkcr5a7wkixnyp60v4d6j3arsb63h54rd30lc5ajfjb3p92kcf";
-    })
-    # @see https://github.com/mono/gtk-sharp/pull/263
-    (fetchpatch {
-      name = "disambiguate_Gtk.Range.patch";
-      url = "https://github.com/mono/gtk-sharp/commit/a00552ad68ae349e89e440dca21b86dbd6bccd30.patch";
-      sha256 = "1ylplr9g9x7ybsgrydsgr6p3g7w6i46yng1hnl3afgn4vj45rag2";
-    })
-  ];
-
-  dontStrip = true;
-
-  inherit monoDLLFixer;
-
-  passthru = {
-    inherit gtk3;
-  };
-
-  meta = {
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/gtk-sharp/builder.sh b/pkgs/development/libraries/gtk-sharp/builder.sh
deleted file mode 100644
index 946b65d98a58..000000000000
--- a/pkgs/development/libraries/gtk-sharp/builder.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-genericBuild
-
-# !!! hack
-export ALL_INPUTS="$out $pkgs"
-
-find $out -name "*.dll.config" | while read configFile; do
-    echo "modifying config file $configFile"
-    $monoDLLFixer "$configFile"
-done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6545a0727f87..13d56a398066 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7002,10 +7002,6 @@ with pkgs;
     x11Support = true;
   };
 
-  gtk-sharp-2_0 = callPackage ../development/libraries/gtk-sharp/2.0.nix { };
-
-  gtk-sharp-3_0 = callPackage ../development/libraries/gtk-sharp/3.0.nix { };
-
   gtk-mac-integration-gtk2 = gtk-mac-integration.override {
     gtk = gtk2;
   };
