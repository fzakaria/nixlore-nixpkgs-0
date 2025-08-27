From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnunet{,-gtk}: move to by-name
Date: Wed, 27 Aug 2025 20:05:07 +0000
Message-ID: <437648.patch.2fc4da0c7ad9@nixpkgs.nixlore.dev>
In-Reply-To: <437648@nixpkgs.nixlore.dev>
References: <437648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437648/commits/2fc4da0c7ad9f7b3814e8fbb33cd9f8fac309109
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also enable strictDeps = true; if needed

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../networking/p2p/gnunet/default.nix         | 134 ------------------
 .../networking/p2p/gnunet/gtk.nix             |  53 -------
 pkgs/by-name/gn/gnunet-gtk/package.nix        |  55 +++++++
 pkgs/by-name/gn/gnunet/package.nix            | 134 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 189 insertions(+), 191 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/gnunet/default.nix
 delete mode 100644 pkgs/applications/networking/p2p/gnunet/gtk.nix
 create mode 100644 pkgs/by-name/gn/gnunet-gtk/package.nix
 create mode 100644 pkgs/by-name/gn/gnunet/package.nix

diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
deleted file mode 100644
index a7f7dbf90f5c..000000000000
--- a/pkgs/applications/networking/p2p/gnunet/default.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-
-  # build-time deps
-  libtool,
-  makeWrapper,
-  meson,
-  ninja,
-  pkg-config,
-
-  # runtime deps
-  adns,
-  bashNonInteractive,
-  curl,
-  gettext,
-  gmp,
-  gnutls,
-  jansson,
-  libextractor,
-  libgcrypt,
-  libgnurl,
-  libidn,
-  libmicrohttpd,
-  libogg,
-  libopus,
-  libpulseaudio,
-  libsodium,
-  libunistring,
-  libxml2,
-  ncurses,
-  sqlite,
-  zlib,
-
-  postgresqlSupport ? true,
-  libpq,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnunet";
-  version = "0.24.3";
-
-  src = fetchurl {
-    url = "mirror://gnu/gnunet/gnunet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WwaJew6ESJu7Q4J47HPkNiRCsuBaY+QAI+wdDMzGxXY=";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    gettext # msgfmt
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    adns
-    bashNonInteractive
-    curl
-    gmp
-    gnutls
-    jansson
-    libextractor
-    libgcrypt
-    libgnurl
-    libidn
-    libmicrohttpd
-    libogg
-    libopus
-    libpulseaudio
-    libsodium
-    libtool
-    libunistring
-    libxml2
-    ncurses
-    sqlite
-    zlib
-  ]
-  ++ lib.optional postgresqlSupport libpq;
-
-  strictDeps = true;
-
-  preConfigure = ''
-    # Brute force: since nix-worker chroots don't provide
-    # /etc/{resolv.conf,hosts}, replace all references to `localhost'
-    # by their IPv4 equivalent.
-    find . \( -name \*.c -or -name \*.conf \) | \
-      xargs sed -i -e 's|\<localhost\>|127.0.0.1|g'
-
-    # Make sure the tests don't rely on `/tmp', for the sake of chroot
-    # builds.
-    find . \( -iname \*test\*.c -or -name \*.conf \) | \
-      xargs sed -i -e "s|/tmp|$TMPDIR|g"
-  '';
-
-  # unfortunately, there's still a few failures with impure tests
-  doCheck = false;
-  checkPhase = ''
-    export GNUNET_PREFIX="$out"
-    export PATH="$out/bin:$PATH"
-    make -k check
-  '';
-
-  meta = {
-    description = "GNU's decentralized anonymous and censorship-resistant P2P framework";
-
-    longDescription = ''
-      GNUnet is a framework for secure peer-to-peer networking that
-      does not use any centralized or otherwise trusted services.  A
-      first service implemented on top of the networking layer
-      allows anonymous censorship-resistant file-sharing.  Anonymity
-      is provided by making messages originating from a peer
-      indistinguishable from messages that the peer is routing.  All
-      peers act as routers and use link-encrypted connections with
-      stable bandwidth utilization to communicate with each other.
-      GNUnet uses a simple, excess-based economic model to allocate
-      resources.  Peers in GNUnet monitor each others behavior with
-      respect to resource usage; peers that contribute to the
-      network are rewarded with better service.
-    '';
-
-    homepage = "https://gnunet.org/";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ pstn ];
-    teams = with lib.teams; [ ngi ];
-    platforms = lib.platforms.unix;
-    changelog = "https://git.gnunet.org/gnunet.git/tree/ChangeLog?h=v${finalAttrs.version}";
-    # meson: "Can not run test applications in this cross environment." (for dane_verify_crt_raw)
-    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  };
-})
diff --git a/pkgs/applications/networking/p2p/gnunet/gtk.nix b/pkgs/applications/networking/p2p/gnunet/gtk.nix
deleted file mode 100644
index 69cb8c180954..000000000000
--- a/pkgs/applications/networking/p2p/gnunet/gtk.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  glade,
-  gnunet,
-  gnutls,
-  gtk3,
-  libextractor,
-  libgcrypt,
-  libsodium,
-  libxml2,
-  pkg-config,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnunet-gtk";
-  version = "0.24.0";
-
-  src = fetchurl {
-    url = "mirror://gnu/gnunet/gnunet-gtk-${finalAttrs.version}.tar.gz";
-    hash = "sha256-rsQzMvOoQEuushd0jBGQt9j6zXj2G1SMax8d4QoDV6s=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glade
-    gnunet
-    gnutls
-    gtk3
-    libextractor
-    libgcrypt
-    libsodium
-    libxml2
-  ];
-
-  configureFlags = [ "--with-gnunet=${gnunet}" ];
-
-  postPatch = "patchShebangs pixmaps/icon-theme-installer";
-
-  postInstall = ''
-    ln -s $out/share/gnunet-gtk/gnunet_logo.png $out/share/gnunet/gnunet-logo-color.png
-  '';
-
-  meta = gnunet.meta // {
-    description = "GNUnet GTK User Interface";
-    homepage = "https://git.gnunet.org/gnunet-gtk.git";
-  };
-})
diff --git a/pkgs/by-name/gn/gnunet-gtk/package.nix b/pkgs/by-name/gn/gnunet-gtk/package.nix
new file mode 100644
index 000000000000..a174a7b7ee44
--- /dev/null
+++ b/pkgs/by-name/gn/gnunet-gtk/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  fetchurl,
+  glade,
+  gnunet,
+  gnutls,
+  gtk3,
+  libextractor,
+  libgcrypt,
+  libsodium,
+  libxml2,
+  pkg-config,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnunet-gtk";
+  version = "0.24.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/gnunet/gnunet-gtk-${finalAttrs.version}.tar.gz";
+    hash = "sha256-rsQzMvOoQEuushd0jBGQt9j6zXj2G1SMax8d4QoDV6s=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glade
+    gnunet
+    gnutls
+    gtk3
+    libextractor
+    libgcrypt
+    libsodium
+    libxml2
+  ];
+
+  configureFlags = [ "--with-gnunet=${gnunet}" ];
+
+  postPatch = "patchShebangs pixmaps/icon-theme-installer";
+
+  postInstall = ''
+    ln -s $out/share/gnunet-gtk/gnunet_logo.png $out/share/gnunet/gnunet-logo-color.png
+  '';
+
+  meta = gnunet.meta // {
+    description = "GNUnet GTK User Interface";
+    homepage = "https://git.gnunet.org/gnunet-gtk.git";
+  };
+})
diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
new file mode 100644
index 000000000000..a7f7dbf90f5c
--- /dev/null
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  # build-time deps
+  libtool,
+  makeWrapper,
+  meson,
+  ninja,
+  pkg-config,
+
+  # runtime deps
+  adns,
+  bashNonInteractive,
+  curl,
+  gettext,
+  gmp,
+  gnutls,
+  jansson,
+  libextractor,
+  libgcrypt,
+  libgnurl,
+  libidn,
+  libmicrohttpd,
+  libogg,
+  libopus,
+  libpulseaudio,
+  libsodium,
+  libunistring,
+  libxml2,
+  ncurses,
+  sqlite,
+  zlib,
+
+  postgresqlSupport ? true,
+  libpq,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnunet";
+  version = "0.24.3";
+
+  src = fetchurl {
+    url = "mirror://gnu/gnunet/gnunet-${finalAttrs.version}.tar.gz";
+    hash = "sha256-WwaJew6ESJu7Q4J47HPkNiRCsuBaY+QAI+wdDMzGxXY=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    gettext # msgfmt
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    adns
+    bashNonInteractive
+    curl
+    gmp
+    gnutls
+    jansson
+    libextractor
+    libgcrypt
+    libgnurl
+    libidn
+    libmicrohttpd
+    libogg
+    libopus
+    libpulseaudio
+    libsodium
+    libtool
+    libunistring
+    libxml2
+    ncurses
+    sqlite
+    zlib
+  ]
+  ++ lib.optional postgresqlSupport libpq;
+
+  strictDeps = true;
+
+  preConfigure = ''
+    # Brute force: since nix-worker chroots don't provide
+    # /etc/{resolv.conf,hosts}, replace all references to `localhost'
+    # by their IPv4 equivalent.
+    find . \( -name \*.c -or -name \*.conf \) | \
+      xargs sed -i -e 's|\<localhost\>|127.0.0.1|g'
+
+    # Make sure the tests don't rely on `/tmp', for the sake of chroot
+    # builds.
+    find . \( -iname \*test\*.c -or -name \*.conf \) | \
+      xargs sed -i -e "s|/tmp|$TMPDIR|g"
+  '';
+
+  # unfortunately, there's still a few failures with impure tests
+  doCheck = false;
+  checkPhase = ''
+    export GNUNET_PREFIX="$out"
+    export PATH="$out/bin:$PATH"
+    make -k check
+  '';
+
+  meta = {
+    description = "GNU's decentralized anonymous and censorship-resistant P2P framework";
+
+    longDescription = ''
+      GNUnet is a framework for secure peer-to-peer networking that
+      does not use any centralized or otherwise trusted services.  A
+      first service implemented on top of the networking layer
+      allows anonymous censorship-resistant file-sharing.  Anonymity
+      is provided by making messages originating from a peer
+      indistinguishable from messages that the peer is routing.  All
+      peers act as routers and use link-encrypted connections with
+      stable bandwidth utilization to communicate with each other.
+      GNUnet uses a simple, excess-based economic model to allocate
+      resources.  Peers in GNUnet monitor each others behavior with
+      respect to resource usage; peers that contribute to the
+      network are rewarded with better service.
+    '';
+
+    homepage = "https://gnunet.org/";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ pstn ];
+    teams = with lib.teams; [ ngi ];
+    platforms = lib.platforms.unix;
+    changelog = "https://git.gnunet.org/gnunet.git/tree/ChangeLog?h=v${finalAttrs.version}";
+    # meson: "Can not run test applications in this cross environment." (for dane_verify_crt_raw)
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 780faa072ac8..de6d590b8e85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11850,10 +11850,6 @@ with pkgs;
     jdk = jdk.override { enableJavaFX = true; };
   };
 
-  gnunet = callPackage ../applications/networking/p2p/gnunet { };
-
-  gnunet-gtk = callPackage ../applications/networking/p2p/gnunet/gtk.nix { };
-
   gphoto2 = callPackage ../applications/misc/gphoto2 { };
 
   gphoto2fs = callPackage ../applications/misc/gphoto2/gphotofs.nix { };
