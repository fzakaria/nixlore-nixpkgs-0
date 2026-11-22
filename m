From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez-headers: 5.87 -> 5.88
Date: Sun, 22 Nov 2026 20:37:34 +0000
Message-ID: <591835.patch.afbb7bffcfe9@nixpkgs.nixlore.dev>
In-Reply-To: <591835@nixpkgs.nixlore.dev>
References: <591835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591835/commits/afbb7bffcfe98f082967bbcd014e9199456caafb
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bl/bluez-headers/package.nix |  4 +--
 pkgs/by-name/bl/bluez/lreadline.patch     | 41 +++++++++--------------
 pkgs/by-name/bl/bluez/package.nix         |  8 -----
 3 files changed, 18 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/bl/bluez-headers/package.nix b/pkgs/by-name/bl/bluez-headers/package.nix
index 1dca81341d4e..ca6500cfd317 100644
--- a/pkgs/by-name/bl/bluez-headers/package.nix
+++ b/pkgs/by-name/bl/bluez-headers/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez-headers";
-  version = "5.87";
+  version = "5.88";
 
   # This package has the source, because of the emulatorAvailable check in the
   # bluez function args, that causes an infinite recursion with Python on cross
   # builds.
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Jr3PLOvXMQxvWYhQYGsDfvDFFf5mCOvFTSLFDEwys18=";
+    hash = "sha256-aVLDnrX4sO5xLMUKs7z/A74XxBDdl8pkD0hJ2aFlO6M=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/bl/bluez/lreadline.patch b/pkgs/by-name/bl/bluez/lreadline.patch
index 43f000e3f3d8..8deb9abda603 100644
--- a/pkgs/by-name/bl/bluez/lreadline.patch
+++ b/pkgs/by-name/bl/bluez/lreadline.patch
@@ -1,8 +1,8 @@
-diff --git a/Makefile.tools b/Makefile.tools
-index 1a4e56608..a8bff6df3 100644
---- a/Makefile.tools
-+++ b/Makefile.tools
-@@ -20,7 +20,7 @@ client_bluetoothctl_SOURCES = client/main.c \
+diff --git i/Makefile.tools w/Makefile.tools
+index 3a376b3..00220d0 100644
+--- i/Makefile.tools
++++ w/Makefile.tools
+@@ -21,7 +21,7 @@ client_bluetoothctl_SOURCES = client/main.c \
  					client/cs.h client/cs.c
  client_bluetoothctl_LDADD = lib/libbluetooth-internal.la \
  			gdbus/libgdbus-internal.la src/libshared-glib.la \
@@ -11,7 +11,7 @@ index 1a4e56608..a8bff6df3 100644
  endif
  
  if ZSH_COMPLETIONS
-@@ -389,7 +389,7 @@ tools_meshctl_SOURCES = tools/meshctl.c \
+@@ -405,7 +405,7 @@ tools_meshctl_SOURCES = tools/meshctl.c \
  				tools/mesh-gatt/onoff-model.c
  tools_meshctl_LDADD = gdbus/libgdbus-internal.la src/libshared-glib.la \
  				lib/libbluetooth-internal.la \
@@ -20,7 +20,7 @@ index 1a4e56608..a8bff6df3 100644
  endif
  
  bin_PROGRAMS +=  tools/mesh-cfgclient
-@@ -406,7 +406,7 @@ tools_mesh_cfgclient_SOURCES = tools/mesh-cfgclient.c \
+@@ -422,7 +422,7 @@ tools_mesh_cfgclient_SOURCES = tools/mesh-cfgclient.c \
  				mesh/crypto.h mesh/crypto.c
  
  tools_mesh_cfgclient_LDADD = lib/libbluetooth-internal.la src/libshared-ell.la \
@@ -29,7 +29,7 @@ index 1a4e56608..a8bff6df3 100644
  
  bin_PROGRAMS +=  tools/mesh-cfgtest
  
-@@ -489,7 +489,7 @@ noinst_PROGRAMS += tools/btmgmt tools/obex-client-tool tools/obex-server-tool \
+@@ -507,7 +507,7 @@ noinst_PROGRAMS += tools/btmgmt tools/obex-client-tool tools/obex-server-tool \
  tools_obex_client_tool_SOURCES = $(gobex_sources) $(btio_sources) \
  						tools/obex-client-tool.c
  tools_obex_client_tool_LDADD = lib/libbluetooth-internal.la \
@@ -38,7 +38,7 @@ index 1a4e56608..a8bff6df3 100644
  
  tools_obex_server_tool_SOURCES = $(gobex_sources) $(btio_sources) \
  						tools/obex-server-tool.c
-@@ -500,16 +500,16 @@ tools_bluetooth_player_SOURCES = tools/bluetooth-player.c client/print.c \
+@@ -518,16 +518,16 @@ tools_bluetooth_player_SOURCES = tools/bluetooth-player.c client/print.c \
  				client/player.c
  tools_bluetooth_player_LDADD = gdbus/libgdbus-internal.la \
  				src/libshared-glib.la \
@@ -55,29 +55,20 @@ index 1a4e56608..a8bff6df3 100644
  tools_btmgmt_LDADD = lib/libbluetooth-internal.la src/libshared-glib.la \
 -				$(GLIB_LIBS) -lreadline
 +				$(GLIB_LIBS) $(READLINE_LIBS)
- if DEPRECATED
- noinst_PROGRAMS += attrib/gatttool
- 
-@@ -519,7 +519,7 @@ attrib_gatttool_SOURCES = attrib/gatttool.c attrib/att.c attrib/gatt.c \
- 				attrib/utils.c src/log.c client/display.c \
- 				client/display.h
- attrib_gatttool_LDADD = lib/libbluetooth-internal.la \
--			src/libshared-glib.la $(GLIB_LIBS) -lreadline
-+			src/libshared-glib.la $(GLIB_LIBS) $(READLINE_LIBS)
- 
  endif
- endif
-@@ -575,5 +575,5 @@ client/btpclient/btpclient.$(OBJEXT): src/libshared-ell.la ell/internal
+ 
+ if CUPS
+@@ -585,5 +585,5 @@ client/btpclient/btpclient.$(OBJEXT): src/libshared-ell.la ell/internal
  
  client_btpclient_btpclientctl_SOURCES = client/btpclient/btpclientctl.c client/display.c
  client_btpclient_btpclientctl_LDADD = src/libshared-mainloop.la src/libshared-glib.la \
 -				lib/libbluetooth-internal.la -lreadline
 +				lib/libbluetooth-internal.la $(READLINE_LIBS)
  endif
-diff --git a/configure.ac b/configure.ac
-index b011e9b0a..10f1af4af 100644
---- a/configure.ac
-+++ b/configure.ac
+diff --git i/configure.ac w/configure.ac
+index d69b50f..9f0cd14 100644
+--- i/configure.ac
++++ w/configure.ac
 @@ -340,8 +340,7 @@ AC_ARG_ENABLE(client, AS_HELP_STRING([--disable-client],
  AM_CONDITIONAL(CLIENT, test "${enable_client}" != "no")
  
diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 72605eee52f6..059bb9feb211 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -8,7 +8,6 @@
   docutils,
   ell,
   enableExperimental ? false,
-  fetchpatch2,
   glib,
   json_c,
   libical,
@@ -33,12 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./lreadline.patch
-    # https://github.com/bluez/bluez/issues/2282
-    (fetchpatch2 {
-      name = "fix-uuid-discovery-segfault";
-      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=82af2beafc39510e2c4a439bf44faea711d6503f";
-      hash = "sha256-Zf5J4USdfwKe7DVfivyj2q15LPy2GkUqVUq2tE1bG6M=";
-    })
   ];
 
   buildInputs = [
@@ -159,7 +152,6 @@ stdenv.mkDerivation (finalAttrs: {
         filename=$(basename $files)
         install -Dm755 tools/$filename $out/bin/$filename
       done
-      install -Dm755 attrib/gatttool $out/bin/gatttool
     ''
     + lib.optionalString installTests ''
       mkdir -p $test/{bin,test}
