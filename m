From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] cups: move to by-name
Date: Thu, 23 Oct 2025 12:12:49 +0000
Message-ID: <454871.patch.1a53ee523cc6@nixpkgs.nixlore.dev>
In-Reply-To: <454871@nixpkgs.nixlore.dev>
References: <454871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454871/commits/1a53ee523cc63cfd9535d1b29a0d40ce5611856d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6d28c8cc7ed09b710fdebe36b2c8ea0eb857481)
---
 pkgs/by-name/cu/cups/package.nix | 186 +++++++++++++++++++++++++++++++
 pkgs/misc/cups/default.nix       | 186 -------------------------------
 pkgs/top-level/all-packages.nix  |   2 -
 3 files changed, 186 insertions(+), 188 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups/package.nix
 delete mode 100644 pkgs/misc/cups/default.nix

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
new file mode 100644
index 000000000000..7ca9ce3dfe28
--- /dev/null
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -0,0 +1,186 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  removeReferencesTo,
+  zlib,
+  libjpeg,
+  libpng,
+  libtiff,
+  pam,
+  dbus,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  acl,
+  gmp,
+  darwin,
+  libusb1 ? null,
+  gnutls ? null,
+  avahi ? null,
+  libpaper ? null,
+  coreutils,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cups";
+  version = "2.4.12";
+
+  src = fetchurl {
+    url = "https://github.com/OpenPrinting/cups/releases/download/v${version}/cups-${version}-source.tar.gz";
+    hash = "sha256-sd3hkaSuJ2DEciDILKYVWijDgnAebBoBWdEFSZAjHVk=";
+  };
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "man"
+  ];
+
+  postPatch = ''
+    substituteInPlace cups/testfile.c \
+      --replace 'cupsFileFind("cat", "/bin' 'cupsFileFind("cat", "${coreutils}/bin'
+
+      # The cups.socket unit shouldn't be part of cups.service: stopping the
+      # service would stop the socket and break subsequent socket activations.
+      # See https://github.com/apple/cups/issues/6005
+      sed -i '/PartOf=cups.service/d' scheduler/cups.socket.in
+  ''
+  +
+    lib.optionalString
+      (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12")
+      ''
+        substituteInPlace backend/usb-darwin.c \
+          --replace "kIOMainPortDefault" "kIOMasterPortDefault"
+      '';
+
+  nativeBuildInputs = [
+    pkg-config
+    removeReferencesTo
+  ];
+
+  buildInputs = [
+    zlib
+    libjpeg
+    libpng
+    libtiff
+    libusb1
+    gnutls
+    libpaper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    avahi
+    pam
+    dbus
+    acl
+  ]
+  ++ lib.optional enableSystemd systemd;
+
+  propagatedBuildInputs = [ gmp ];
+
+  configurePlatforms = lib.optionals stdenv.hostPlatform.isLinux [
+    "build"
+    "host"
+  ];
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--enable-raw-printing"
+    "--enable-threads"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--enable-dbus"
+    "--enable-pam"
+    "--with-dbusdir=${placeholder "out"}/share/dbus-1"
+  ]
+  ++ lib.optional (libusb1 != null) "--enable-libusb"
+  ++ lib.optional (gnutls != null) "--enable-ssl"
+  ++ lib.optional (avahi != null) "--enable-avahi"
+  ++ lib.optional (libpaper != null) "--enable-libpaper";
+
+  # AR has to be an absolute path
+  preConfigure = ''
+    export AR="${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar"
+    configureFlagsArray+=(
+      # Put just lib/* and locale into $lib; this didn't work directly.
+      # lib/cups is moved back to $out in postInstall.
+      # Beware: some parts of cups probably don't fully respect these.
+      "--prefix=$lib"
+      "--datadir=$out/share"
+      "--localedir=$lib/share/locale"
+
+      "--with-systemd=$out/lib/systemd/system"
+
+      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+        "--with-bundledir=$out"
+      ''}
+    )
+  '';
+
+  installFlags = [
+    # Don't try to write in /var at build time.
+    "CACHEDIR=$(TMPDIR)/dummy"
+    "LAUNCHD_DIR=$(TMPDIR)/dummy"
+    "LOGDIR=$(TMPDIR)/dummy"
+    "REQUESTS=$(TMPDIR)/dummy"
+    "STATEDIR=$(TMPDIR)/dummy"
+    # Idem for /etc.
+    "PAMDIR=$(out)/etc/pam.d"
+    "XINETD=$(out)/etc/xinetd.d"
+    "SERVERROOT=$(out)/etc/cups"
+    # Idem for /usr.
+    "MENUDIR=$(out)/share/applications"
+    "ICONDIR=$(out)/share/icons"
+    # Work around a Makefile bug.
+    "CUPS_PRIMARY_SYSTEM_GROUP=root"
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    libexec=${if stdenv.hostPlatform.isDarwin then "libexec/cups" else "lib/cups"}
+    moveToOutput $libexec "$out"
+
+    # $lib contains references to $out/share/cups.
+    # CUPS is working without them, so they are not vital.
+    find "$lib" -type f -exec grep -q "$out" {} \; \
+         -printf "removing references from %p\n" \
+         -exec remove-references-to -t "$out" {} +
+
+    # Delete obsolete stuff that conflicts with cups-filters.
+    rm -rf $out/share/cups/banners $out/share/cups/data/testprint
+
+    moveToOutput bin/cups-config "$dev"
+    sed -e "/^cups_serverbin=/s|$lib|$out|" \
+        -i "$dev/bin/cups-config"
+
+    for f in "$out"/lib/systemd/system/*; do
+      substituteInPlace "$f" --replace "$lib/$libexec" "$out/$libexec"
+    done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Use xdg-open when on Linux
+    substituteInPlace "$out"/share/applications/cups.desktop \
+      --replace "Exec=htmlview" "Exec=xdg-open"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests)
+      cups-pdf
+      printing-service
+      printing-socket
+      printing-service-notcp
+      printing-socket-notcp
+      ;
+  };
+
+  meta = with lib; {
+    homepage = "https://openprinting.github.io/cups/";
+    description = "Standards-based printing system for UNIX";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ matthewbauer ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
deleted file mode 100644
index 7ca9ce3dfe28..000000000000
--- a/pkgs/misc/cups/default.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  removeReferencesTo,
-  zlib,
-  libjpeg,
-  libpng,
-  libtiff,
-  pam,
-  dbus,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
-  acl,
-  gmp,
-  darwin,
-  libusb1 ? null,
-  gnutls ? null,
-  avahi ? null,
-  libpaper ? null,
-  coreutils,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cups";
-  version = "2.4.12";
-
-  src = fetchurl {
-    url = "https://github.com/OpenPrinting/cups/releases/download/v${version}/cups-${version}-source.tar.gz";
-    hash = "sha256-sd3hkaSuJ2DEciDILKYVWijDgnAebBoBWdEFSZAjHVk=";
-  };
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-    "man"
-  ];
-
-  postPatch = ''
-    substituteInPlace cups/testfile.c \
-      --replace 'cupsFileFind("cat", "/bin' 'cupsFileFind("cat", "${coreutils}/bin'
-
-      # The cups.socket unit shouldn't be part of cups.service: stopping the
-      # service would stop the socket and break subsequent socket activations.
-      # See https://github.com/apple/cups/issues/6005
-      sed -i '/PartOf=cups.service/d' scheduler/cups.socket.in
-  ''
-  +
-    lib.optionalString
-      (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12")
-      ''
-        substituteInPlace backend/usb-darwin.c \
-          --replace "kIOMainPortDefault" "kIOMasterPortDefault"
-      '';
-
-  nativeBuildInputs = [
-    pkg-config
-    removeReferencesTo
-  ];
-
-  buildInputs = [
-    zlib
-    libjpeg
-    libpng
-    libtiff
-    libusb1
-    gnutls
-    libpaper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    avahi
-    pam
-    dbus
-    acl
-  ]
-  ++ lib.optional enableSystemd systemd;
-
-  propagatedBuildInputs = [ gmp ];
-
-  configurePlatforms = lib.optionals stdenv.hostPlatform.isLinux [
-    "build"
-    "host"
-  ];
-  configureFlags = [
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--enable-raw-printing"
-    "--enable-threads"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "--enable-dbus"
-    "--enable-pam"
-    "--with-dbusdir=${placeholder "out"}/share/dbus-1"
-  ]
-  ++ lib.optional (libusb1 != null) "--enable-libusb"
-  ++ lib.optional (gnutls != null) "--enable-ssl"
-  ++ lib.optional (avahi != null) "--enable-avahi"
-  ++ lib.optional (libpaper != null) "--enable-libpaper";
-
-  # AR has to be an absolute path
-  preConfigure = ''
-    export AR="${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar"
-    configureFlagsArray+=(
-      # Put just lib/* and locale into $lib; this didn't work directly.
-      # lib/cups is moved back to $out in postInstall.
-      # Beware: some parts of cups probably don't fully respect these.
-      "--prefix=$lib"
-      "--datadir=$out/share"
-      "--localedir=$lib/share/locale"
-
-      "--with-systemd=$out/lib/systemd/system"
-
-      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-        "--with-bundledir=$out"
-      ''}
-    )
-  '';
-
-  installFlags = [
-    # Don't try to write in /var at build time.
-    "CACHEDIR=$(TMPDIR)/dummy"
-    "LAUNCHD_DIR=$(TMPDIR)/dummy"
-    "LOGDIR=$(TMPDIR)/dummy"
-    "REQUESTS=$(TMPDIR)/dummy"
-    "STATEDIR=$(TMPDIR)/dummy"
-    # Idem for /etc.
-    "PAMDIR=$(out)/etc/pam.d"
-    "XINETD=$(out)/etc/xinetd.d"
-    "SERVERROOT=$(out)/etc/cups"
-    # Idem for /usr.
-    "MENUDIR=$(out)/share/applications"
-    "ICONDIR=$(out)/share/icons"
-    # Work around a Makefile bug.
-    "CUPS_PRIMARY_SYSTEM_GROUP=root"
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    libexec=${if stdenv.hostPlatform.isDarwin then "libexec/cups" else "lib/cups"}
-    moveToOutput $libexec "$out"
-
-    # $lib contains references to $out/share/cups.
-    # CUPS is working without them, so they are not vital.
-    find "$lib" -type f -exec grep -q "$out" {} \; \
-         -printf "removing references from %p\n" \
-         -exec remove-references-to -t "$out" {} +
-
-    # Delete obsolete stuff that conflicts with cups-filters.
-    rm -rf $out/share/cups/banners $out/share/cups/data/testprint
-
-    moveToOutput bin/cups-config "$dev"
-    sed -e "/^cups_serverbin=/s|$lib|$out|" \
-        -i "$dev/bin/cups-config"
-
-    for f in "$out"/lib/systemd/system/*; do
-      substituteInPlace "$f" --replace "$lib/$libexec" "$out/$libexec"
-    done
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    # Use xdg-open when on Linux
-    substituteInPlace "$out"/share/applications/cups.desktop \
-      --replace "Exec=htmlview" "Exec=xdg-open"
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests)
-      cups-pdf
-      printing-service
-      printing-socket
-      printing-service-notcp
-      printing-socket-notcp
-      ;
-  };
-
-  meta = with lib; {
-    homepage = "https://openprinting.github.io/cups/";
-    description = "Standards-based printing system for UNIX";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ matthewbauer ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fa5416e8bd0..0f075efc6604 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16180,8 +16180,6 @@ with pkgs;
 
   brgenml1lpr = pkgsi686Linux.callPackage ../misc/cups/drivers/brgenml1lpr { };
 
-  cups = callPackage ../misc/cups { };
-
   cups-filters = callPackage ../misc/cups/filters.nix { };
 
   cups-pk-helper = callPackage ../misc/cups/cups-pk-helper.nix { };
