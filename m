From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] libepc: drop
Date: Sun, 07 Jun 2026 22:46:37 +0000
Message-ID: <529295.patch.84b59fafeda7@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/84b59fafeda7ce60f7ef06bf6e907c733e8deb3d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libepc has been archived upstream, and hasn't otherwise received code
changes since before 2018. It also depends on the insecure libsoup 2.4,
so we drop it as part of that removal effort.
---
 pkgs/by-name/li/libepc/no-avahi-ui.patch | 36 ------------
 pkgs/by-name/li/libepc/package.nix       | 75 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 1 insertion(+), 111 deletions(-)
 delete mode 100644 pkgs/by-name/li/libepc/no-avahi-ui.patch
 delete mode 100644 pkgs/by-name/li/libepc/package.nix

diff --git a/pkgs/by-name/li/libepc/no-avahi-ui.patch b/pkgs/by-name/li/libepc/no-avahi-ui.patch
deleted file mode 100644
index 4649ecbe27ce..000000000000
--- a/pkgs/by-name/li/libepc/no-avahi-ui.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/Makefile.am b/Makefile.am
-index acf0d25..13022d1 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -32,8 +32,6 @@ noinst_PROGRAMS = \
- 	examples/lookup-resource \
- 	examples/service-browser \
- 	examples/simple-publisher \
--	examples/consumer-ui \
--	examples/publisher-ui \
- 	examples/server-credentials \
- 	$(TESTS)
- TESTS = \
-@@ -155,10 +153,6 @@ examples_service_browser_LDADD			= $(example_epc_libs)
- examples_simple_publisher_CFLAGS		= $(example_epc_cflags)
- examples_simple_publisher_LDADD			= $(example_epc_libs)
- 
--examples_consumer_ui_CFLAGS			= $(example_epc_ui_cflags) $(AVAHI_UI_CFLAGS)
--examples_consumer_ui_LDADD			= $(example_epc_ui_libs) $(AVAHI_UI_LIBS)
--examples_publisher_ui_CFLAGS			= $(example_epc_ui_cflags) $(AVAHI_UI_CFLAGS) -rdynamic
--examples_publisher_ui_LDADD			= $(example_epc_ui_libs) $(AVAHI_UI_LIBS)
- examples_server_credentials_CFLAGS		= $(example_epc_ui_cflags)
- examples_server_credentials_LDADD		= $(example_epc_ui_libs)
- 
-diff --git a/configure.ac b/configure.ac
-index d68bf94..89bd471 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -53,7 +53,6 @@ PKG_CHECK_EXISTS([$GIO_REQUIREMENT],
-                   GIO=$GIO_REQUIREMENT],
-                  [AC_MSG_RESULT([no])])
- 
--PKG_CHECK_MODULES(AVAHI_UI,  [avahi-ui-gtk3     >= 0.6])
- PKG_CHECK_MODULES(LIBEPC,    [avahi-client >= 0.6
-                               avahi-glib   >= 0.6
-                               glib-2.0     >= 2.36
diff --git a/pkgs/by-name/li/libepc/package.nix b/pkgs/by-name/li/libepc/package.nix
deleted file mode 100644
index e9d642d2a7d1..000000000000
--- a/pkgs/by-name/li/libepc/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  autoreconfHook,
-  gnome-common,
-  pkg-config,
-  intltool,
-  gtk-doc,
-  glib,
-  avahi,
-  gnutls,
-  libuuid,
-  libsoup_2_4,
-  gtk3,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libepc";
-  version = "0.4.6";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libepc/${lib.versions.majorMinor finalAttrs.version}/libepc-${finalAttrs.version}.tar.xz";
-    sha256 = "1s3svb2slqjsrqfv50c2ymnqcijcxb5gnx6bfibwh9l5ga290n91";
-  };
-
-  patches = [
-    # Remove dependency that is only needed by uninstalled examples.
-    ./no-avahi-ui.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gnome-common
-    pkg-config
-    intltool
-    gtk-doc
-  ];
-
-  buildInputs = [
-    glib
-    libuuid
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    avahi
-    gnutls
-    libsoup_2_4
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libepc";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = {
-    description = "Easy Publish and Consume Library";
-    homepage = "https://gitlab.gnome.org/Archive/libepc";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.bot-wxt1221 ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 304673153894..72f8e29ebc7b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1138,6 +1138,7 @@ mapAliases {
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
   libdynd = throw "'libdynd' has been removed due to lack of maintenance"; # Added 2026-03-24
+  libepc = throw "'libepc' has been removed as it was archived upstream and depended on libsoup 2.4"; # Added 2026-06-07
   libertine-g = warnAlias "'libertine-g' has been renamed to 'linux-libertine-g'" linux-libertine-g; # Added 2026-02-20
   libevdevplus = throw "'libevdevplus' has been removed, as it was unmaintained upstream since 2021, no longer builds, and is no longer used by anything"; # Added 2025-11-02
   libfakeXinerama = warnAlias "'libfakeXinerama' has been renamed to 'libfakexinerama'" libfakexinerama; # Added 2026-02-08
