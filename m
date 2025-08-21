From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] wraith: move to by-name
Date: Thu, 21 Aug 2025 08:34:07 +0000
Message-ID: <435514.patch.ef7f010d24ac@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/ef7f010d24acdbffbd713d25e8bafd9e20025f93
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/wraith/configure.patch     | 58 -------------------
 .../networking/irc/wraith/default.nix         | 54 -----------------
 .../networking/irc/wraith/dlopen.patch        | 48 ---------------
 pkgs/by-name/wr/wraith/configure.patch        | 58 +++++++++++++++++++
 pkgs/by-name/wr/wraith/dlopen.patch           | 48 +++++++++++++++
 pkgs/by-name/wr/wraith/package.nix            | 54 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 160 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/wraith/configure.patch
 delete mode 100644 pkgs/applications/networking/irc/wraith/default.nix
 delete mode 100644 pkgs/applications/networking/irc/wraith/dlopen.patch
 create mode 100644 pkgs/by-name/wr/wraith/configure.patch
 create mode 100644 pkgs/by-name/wr/wraith/dlopen.patch
 create mode 100644 pkgs/by-name/wr/wraith/package.nix

diff --git a/pkgs/applications/networking/irc/wraith/configure.patch b/pkgs/applications/networking/irc/wraith/configure.patch
deleted file mode 100644
index 2ecba77920eb..000000000000
--- a/pkgs/applications/networking/irc/wraith/configure.patch
+++ /dev/null
@@ -1,58 +0,0 @@
---- a/configure
-+++ b/configure
-@@ -6143,53 +6143,8 @@ rm -f confcache
- #AC_CHECK_HEADERS(openssl/ssl.h openssl/crypto.h)
- #AC_CHECK_HEADERS(zlib.h)
- 
--{ $as_echo "$as_me:${as_lineno-$LINENO}: checking for path to OpenSSL" >&5
--$as_echo_n "checking for path to OpenSSL... " >&6; }
--
--
--# Check whether --with-openssl was given.
--if test "${with_openssl+set}" = set; then :
--  withval=$with_openssl; with_openssl_path=$withval
--else
--  with_openssl_path=auto
--fi
--
--
--
--cf_openssl_basedir=""
--if test "$with_openssl_path" != "auto"; then
--    cf_openssl_basedir="`echo ${with_openssl_path} | sed 's/\/$//'`"
--else
--    for dirs in /usr/local/ssl /usr/pkg /usr/local /usr/local/openssl; do
--    if test -f "${dirs}/include/openssl/opensslv.h" && test -f "${dirs}/lib/libssl.so"; then
--      cf_openssl_basedir="${dirs}"
--      break
--    fi
--  done
--  unset dirs
--fi
--if test ! -z "$cf_openssl_basedir"; then
--  if test -f "${cf_openssl_basedir}/include/openssl/opensslv.h" && test -f "${cf_openssl_basedir}/lib/libssl.so"; then
--    SSL_INCLUDES="-I${cf_openssl_basedir}/include"
--    SSL_LIBS="-L${cf_openssl_basedir}/lib"
--  else
--        cf_openssl_basedir=""
--  fi
--else
--    if test -f "/usr/include/openssl/opensslv.h" ; then
--    cf_openssl_basedir="/usr"
--  fi
--fi
--
--if test ! -z "$cf_openssl_basedir"; then
--  { $as_echo "$as_me:${as_lineno-$LINENO}: result: $cf_openssl_basedir" >&5
--$as_echo "$cf_openssl_basedir" >&6; }
--else
--  { $as_echo "$as_me:${as_lineno-$LINENO}: result: not found" >&5
--$as_echo "not found" >&6; }
--  as_fn_error 1 "OpenSSL is required." "$LINENO" 5
--fi
--unset cf_openssl_basedir
-+SSL_INCLUDES="-I@openssl.dev@/include"
-+SSL_LIBS="-L@openssl-lib@/lib"
- 
- save_CXX="$CXX"
- CXX="$CXX $SSL_INCLUDES"
diff --git a/pkgs/applications/networking/irc/wraith/default.nix b/pkgs/applications/networking/irc/wraith/default.nix
deleted file mode 100644
index 1a6f26aa2699..000000000000
--- a/pkgs/applications/networking/irc/wraith/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  openssl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wraith";
-  version = "1.4.10";
-  src = fetchurl {
-    url = "mirror://sourceforge/wraithbotpack/wraith-v${version}.tar.gz";
-    sha256 = "1h8159g6wh1hi69cnhqkgwwwa95fa6z1zrzjl219mynbf6vjjzkw";
-  };
-  hardeningDisable = [ "format" ];
-  buildInputs = [ openssl ];
-  patches = [
-    ./configure.patch
-    ./dlopen.patch
-  ];
-  postPatch = ''
-    substituteInPlace configure        --subst-var-by openssl.dev ${openssl.dev} \
-                                       --subst-var-by openssl-lib ${lib.getLib openssl}
-    substituteInPlace src/libssl.cc    --subst-var-by openssl ${lib.getLib openssl}
-    substituteInPlace src/libcrypto.cc --subst-var-by openssl ${lib.getLib openssl}
-  '';
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a wraith $out/bin/wraith
-    ln -s wraith $out/bin/hub
-  '';
-
-  meta = with lib; {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "IRC channel management bot written purely in C/C++";
-    longDescription = ''
-      Wraith is an IRC channel management bot written purely in C/C++. It has
-      been in development since late 2003. It is based on Eggdrop 1.6.12 but has
-      since evolved into something much different at its core. TCL and loadable
-      modules are currently not supported.
-
-      Maintainer's Notes:
-      Copy the binary out of the store before running it with the -C option to
-      configure it. See https://github.com/wraith/wraith/wiki/GettingStarted .
-
-      The binary will not run when moved onto non-NixOS systems; use patchelf
-      to fix its runtime dependenices.
-    '';
-    homepage = "https://wraith.botpack.net/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ elitak ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/networking/irc/wraith/dlopen.patch b/pkgs/applications/networking/irc/wraith/dlopen.patch
deleted file mode 100644
index 5bf11eb72692..000000000000
--- a/pkgs/applications/networking/irc/wraith/dlopen.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/src/libcrypto.cc b/src/libcrypto.cc
-index 5139f66..517103f 100644
---- a/src/libcrypto.cc
-+++ b/src/libcrypto.cc
-@@ -100,17 +100,9 @@ int load_libcrypto() {
-   }
- 
-   sdprintf("Loading libcrypto");
-+  dlerror(); // Clear Errors
-+  libcrypto_handle = dlopen("@openssl@/lib/libcrypto.so", RTLD_LAZY|RTLD_GLOBAL);
- 
--  bd::Array<bd::String> libs_list(bd::String("libcrypto.so." SHLIB_VERSION_NUMBER " libcrypto.so libcrypto.so.1.1 libcrypto.so.1.0.0 libcrypto.so.0.9.8 libcrypto.so.10 libcrypto.so.9 libcrypto.so.8 libcrypto.so.7 libcrypto.so.6").split(' '));
--
--  for (size_t i = 0; i < libs_list.length(); ++i) {
--    dlerror(); // Clear Errors
--    libcrypto_handle = dlopen(bd::String(libs_list[i]).c_str(), RTLD_LAZY|RTLD_GLOBAL);
--    if (libcrypto_handle) {
--      sdprintf("Found libcrypto: %s", bd::String(libs_list[i]).c_str());
--      break;
--    }
--  }
-   if (!libcrypto_handle) {
-     fprintf(stderr, STR("Unable to find libcrypto\n"));
-     return(1);
-diff --git a/src/libssl.cc b/src/libssl.cc
-index 6010abc..86e29fc 100644
---- a/src/libssl.cc
-+++ b/src/libssl.cc
-@@ -78,17 +78,9 @@ int load_libssl() {
-   }
- 
-   sdprintf("Loading libssl");
-+  dlerror(); // Clear Errors
-+  libssl_handle = dlopen("@openssl@/lib/libssl.so", RTLD_LAZY);
- 
--  bd::Array<bd::String> libs_list(bd::String("libssl.so." SHLIB_VERSION_NUMBER " libssl.so libssl.so.1.1 libssl.so.1.0.0 libssl.so.0.9.8 libssl.so.10 libssl.so.9 libssl.so.8 libssl.so.7 libssl.so.6").split(' '));
--
--  for (size_t i = 0; i < libs_list.length(); ++i) {
--    dlerror(); // Clear Errors
--    libssl_handle = dlopen(bd::String(libs_list[i]).c_str(), RTLD_LAZY);
--    if (libssl_handle) {
--      sdprintf("Found libssl: %s", bd::String(libs_list[i]).c_str());
--      break;
--    }
--  }
-   if (!libssl_handle) {
-     fprintf(stderr, STR("Unable to find libssl\n"));
-     return(1);
diff --git a/pkgs/by-name/wr/wraith/configure.patch b/pkgs/by-name/wr/wraith/configure.patch
new file mode 100644
index 000000000000..2ecba77920eb
--- /dev/null
+++ b/pkgs/by-name/wr/wraith/configure.patch
@@ -0,0 +1,58 @@
+--- a/configure
++++ b/configure
+@@ -6143,53 +6143,8 @@ rm -f confcache
+ #AC_CHECK_HEADERS(openssl/ssl.h openssl/crypto.h)
+ #AC_CHECK_HEADERS(zlib.h)
+ 
+-{ $as_echo "$as_me:${as_lineno-$LINENO}: checking for path to OpenSSL" >&5
+-$as_echo_n "checking for path to OpenSSL... " >&6; }
+-
+-
+-# Check whether --with-openssl was given.
+-if test "${with_openssl+set}" = set; then :
+-  withval=$with_openssl; with_openssl_path=$withval
+-else
+-  with_openssl_path=auto
+-fi
+-
+-
+-
+-cf_openssl_basedir=""
+-if test "$with_openssl_path" != "auto"; then
+-    cf_openssl_basedir="`echo ${with_openssl_path} | sed 's/\/$//'`"
+-else
+-    for dirs in /usr/local/ssl /usr/pkg /usr/local /usr/local/openssl; do
+-    if test -f "${dirs}/include/openssl/opensslv.h" && test -f "${dirs}/lib/libssl.so"; then
+-      cf_openssl_basedir="${dirs}"
+-      break
+-    fi
+-  done
+-  unset dirs
+-fi
+-if test ! -z "$cf_openssl_basedir"; then
+-  if test -f "${cf_openssl_basedir}/include/openssl/opensslv.h" && test -f "${cf_openssl_basedir}/lib/libssl.so"; then
+-    SSL_INCLUDES="-I${cf_openssl_basedir}/include"
+-    SSL_LIBS="-L${cf_openssl_basedir}/lib"
+-  else
+-        cf_openssl_basedir=""
+-  fi
+-else
+-    if test -f "/usr/include/openssl/opensslv.h" ; then
+-    cf_openssl_basedir="/usr"
+-  fi
+-fi
+-
+-if test ! -z "$cf_openssl_basedir"; then
+-  { $as_echo "$as_me:${as_lineno-$LINENO}: result: $cf_openssl_basedir" >&5
+-$as_echo "$cf_openssl_basedir" >&6; }
+-else
+-  { $as_echo "$as_me:${as_lineno-$LINENO}: result: not found" >&5
+-$as_echo "not found" >&6; }
+-  as_fn_error 1 "OpenSSL is required." "$LINENO" 5
+-fi
+-unset cf_openssl_basedir
++SSL_INCLUDES="-I@openssl.dev@/include"
++SSL_LIBS="-L@openssl-lib@/lib"
+ 
+ save_CXX="$CXX"
+ CXX="$CXX $SSL_INCLUDES"
diff --git a/pkgs/by-name/wr/wraith/dlopen.patch b/pkgs/by-name/wr/wraith/dlopen.patch
new file mode 100644
index 000000000000..5bf11eb72692
--- /dev/null
+++ b/pkgs/by-name/wr/wraith/dlopen.patch
@@ -0,0 +1,48 @@
+diff --git a/src/libcrypto.cc b/src/libcrypto.cc
+index 5139f66..517103f 100644
+--- a/src/libcrypto.cc
++++ b/src/libcrypto.cc
+@@ -100,17 +100,9 @@ int load_libcrypto() {
+   }
+ 
+   sdprintf("Loading libcrypto");
++  dlerror(); // Clear Errors
++  libcrypto_handle = dlopen("@openssl@/lib/libcrypto.so", RTLD_LAZY|RTLD_GLOBAL);
+ 
+-  bd::Array<bd::String> libs_list(bd::String("libcrypto.so." SHLIB_VERSION_NUMBER " libcrypto.so libcrypto.so.1.1 libcrypto.so.1.0.0 libcrypto.so.0.9.8 libcrypto.so.10 libcrypto.so.9 libcrypto.so.8 libcrypto.so.7 libcrypto.so.6").split(' '));
+-
+-  for (size_t i = 0; i < libs_list.length(); ++i) {
+-    dlerror(); // Clear Errors
+-    libcrypto_handle = dlopen(bd::String(libs_list[i]).c_str(), RTLD_LAZY|RTLD_GLOBAL);
+-    if (libcrypto_handle) {
+-      sdprintf("Found libcrypto: %s", bd::String(libs_list[i]).c_str());
+-      break;
+-    }
+-  }
+   if (!libcrypto_handle) {
+     fprintf(stderr, STR("Unable to find libcrypto\n"));
+     return(1);
+diff --git a/src/libssl.cc b/src/libssl.cc
+index 6010abc..86e29fc 100644
+--- a/src/libssl.cc
++++ b/src/libssl.cc
+@@ -78,17 +78,9 @@ int load_libssl() {
+   }
+ 
+   sdprintf("Loading libssl");
++  dlerror(); // Clear Errors
++  libssl_handle = dlopen("@openssl@/lib/libssl.so", RTLD_LAZY);
+ 
+-  bd::Array<bd::String> libs_list(bd::String("libssl.so." SHLIB_VERSION_NUMBER " libssl.so libssl.so.1.1 libssl.so.1.0.0 libssl.so.0.9.8 libssl.so.10 libssl.so.9 libssl.so.8 libssl.so.7 libssl.so.6").split(' '));
+-
+-  for (size_t i = 0; i < libs_list.length(); ++i) {
+-    dlerror(); // Clear Errors
+-    libssl_handle = dlopen(bd::String(libs_list[i]).c_str(), RTLD_LAZY);
+-    if (libssl_handle) {
+-      sdprintf("Found libssl: %s", bd::String(libs_list[i]).c_str());
+-      break;
+-    }
+-  }
+   if (!libssl_handle) {
+     fprintf(stderr, STR("Unable to find libssl\n"));
+     return(1);
diff --git a/pkgs/by-name/wr/wraith/package.nix b/pkgs/by-name/wr/wraith/package.nix
new file mode 100644
index 000000000000..774de51eee94
--- /dev/null
+++ b/pkgs/by-name/wr/wraith/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl_1_1,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wraith";
+  version = "1.4.10";
+  src = fetchurl {
+    url = "mirror://sourceforge/wraithbotpack/wraith-v${version}.tar.gz";
+    sha256 = "1h8159g6wh1hi69cnhqkgwwwa95fa6z1zrzjl219mynbf6vjjzkw";
+  };
+  hardeningDisable = [ "format" ];
+  buildInputs = [ openssl_1_1 ];
+  patches = [
+    ./configure.patch
+    ./dlopen.patch
+  ];
+  postPatch = ''
+    substituteInPlace configure        --subst-var-by openssl.dev ${openssl_1_1.dev} \
+                                       --subst-var-by openssl-lib ${lib.getLib openssl_1_1}
+    substituteInPlace src/libssl.cc    --subst-var-by openssl ${lib.getLib openssl_1_1}
+    substituteInPlace src/libcrypto.cc --subst-var-by openssl ${lib.getLib openssl_1_1}
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a wraith $out/bin/wraith
+    ln -s wraith $out/bin/hub
+  '';
+
+  meta = with lib; {
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = "IRC channel management bot written purely in C/C++";
+    longDescription = ''
+      Wraith is an IRC channel management bot written purely in C/C++. It has
+      been in development since late 2003. It is based on Eggdrop 1.6.12 but has
+      since evolved into something much different at its core. TCL and loadable
+      modules are currently not supported.
+
+      Maintainer's Notes:
+      Copy the binary out of the store before running it with the -C option to
+      configure it. See https://github.com/wraith/wraith/wiki/GettingStarted .
+
+      The binary will not run when moved onto non-NixOS systems; use patchelf
+      to fix its runtime dependenices.
+    '';
+    homepage = "https://wraith.botpack.net/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ elitak ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a1b578e9317..bba4e77c80a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15847,10 +15847,6 @@ with pkgs;
     }
   );
 
-  wraith = callPackage ../applications/networking/irc/wraith {
-    openssl = openssl_1_1;
-  };
-
   xsw = callPackage ../applications/misc/xsw {
     # Enable the next line to use this in terminal.
     # Note that it requires sixel capable terminals such as mlterm
