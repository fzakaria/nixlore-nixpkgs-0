From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipelight: migrate to by-name
Date: Tue, 17 Mar 2026 15:27:05 +0000
Message-ID: <500753.patch.1af17eb7b74b@nixpkgs.nixlore.dev>
In-Reply-To: <500753@nixpkgs.nixlore.dev>
References: <500753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500753/commits/1af17eb7b74b1e4f4c5019b2028da1011aa95882
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipelight/package.nix         |  95 ++++++++++++++
 pkgs/by-name/pi/pipelight/pipelight.patch     | 122 ++++++++++++++++++
 .../pi/pipelight/wine-6.13-new-args.patch     |  42 ++++++
 .../pi/pipelight/wine-7.10-ControlMask.patch  |  26 ++++
 pkgs/tools/misc/pipelight/default.nix         |  93 -------------
 pkgs/tools/misc/pipelight/pipelight.patch     | 122 ------------------
 .../misc/pipelight/wine-6.13-new-args.patch   |  42 ------
 .../pipelight/wine-7.10-ControlMask.patch     |  26 ----
 pkgs/top-level/all-packages.nix               |   5 -
 9 files changed, 285 insertions(+), 288 deletions(-)
 create mode 100644 pkgs/by-name/pi/pipelight/package.nix
 create mode 100644 pkgs/by-name/pi/pipelight/pipelight.patch
 create mode 100644 pkgs/by-name/pi/pipelight/wine-6.13-new-args.patch
 create mode 100644 pkgs/by-name/pi/pipelight/wine-7.10-ControlMask.patch
 delete mode 100644 pkgs/tools/misc/pipelight/default.nix
 delete mode 100644 pkgs/tools/misc/pipelight/pipelight.patch
 delete mode 100644 pkgs/tools/misc/pipelight/wine-6.13-new-args.patch
 delete mode 100644 pkgs/tools/misc/pipelight/wine-7.10-ControlMask.patch

diff --git a/pkgs/by-name/pi/pipelight/package.nix b/pkgs/by-name/pi/pipelight/package.nix
new file mode 100644
index 000000000000..3803e3a1214f
--- /dev/null
+++ b/pkgs/by-name/pi/pipelight/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv_32bit,
+  fetchurl,
+  bash,
+  cabextract,
+  curl,
+  gnupg,
+  libx11,
+  libGLU,
+  libGL,
+  pkgsi686Linux,
+}:
+
+let
+  wine_custom = pkgsi686Linux.wine-staging;
+
+  mozillaPluginPath = "/lib/mozilla/plugins";
+
+  stdenv' = stdenv_32bit;
+
+in
+stdenv'.mkDerivation rec {
+
+  version = "0.2.8.2";
+
+  pname = "pipelight";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/mmueller2012/pipelight/get/v${version}.tar.gz";
+    sha256 = "1kyy6knkr42k34rs661r0f5sf6l1s2jdbphdg89n73ynijqmzjhk";
+  };
+
+  buildInputs = [
+    wine_custom
+    libx11
+    libGLU
+    libGL
+    curl
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
+
+  patches = [
+    ./pipelight.patch
+    ./wine-6.13-new-args.patch
+    # https://source.winehq.org/git/wine.git/commit/cf4a781e987a98a8d48610362a20a320c4a1016d
+    # adds ControlMask as a static variable.
+    ./wine-7.10-ControlMask.patch
+  ];
+
+  configurePhase = ''
+    patchShebangs .
+    ./configure \
+      --prefix=$out \
+      --moz-plugin-path=$out/${mozillaPluginPath} \
+      --wine-path=${wine_custom} \
+      --gpg-exec=${gnupg}/bin/gpg \
+      --bash-interp=${bash}/bin/bash \
+      --downloader=${curl.bin}/bin/curl
+      $configureFlags
+  '';
+
+  passthru = {
+    mozillaPlugin = mozillaPluginPath;
+    wine = wine_custom;
+  };
+
+  postInstall = ''
+    $out/bin/pipelight-plugin --create-mozilla-plugins
+  '';
+
+  preFixup = ''
+    substituteInPlace $out/share/pipelight/install-dependency \
+      --replace cabextract ${cabextract}/bin/cabextract
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "http://pipelight.net/";
+    license = with lib.licenses; [
+      mpl11
+      gpl2Only
+      lgpl21
+    ];
+    description = "Wrapper for using Windows plugins in Linux browsers";
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    mainProgram = "pipelight-plugin";
+  };
+}
diff --git a/pkgs/by-name/pi/pipelight/pipelight.patch b/pkgs/by-name/pi/pipelight/pipelight.patch
new file mode 100644
index 000000000000..fc6666f8f12b
--- /dev/null
+++ b/pkgs/by-name/pi/pipelight/pipelight.patch
@@ -0,0 +1,122 @@
+diff -urN pipelight.old/bin/pipelight-plugin.in pipelight.new/bin/pipelight-plugin.in
+--- pipelight.old/bin/pipelight-plugin.in	2014-07-19 22:53:02.000000000 +0200
++++ pipelight.new/bin/pipelight-plugin.in	2014-07-27 00:02:39.275834030 +0200
+@@ -92,7 +92,7 @@
+	PLUGIN_PATH=$(realpath "$PLUGIN_PATH")
+
+	# Global installation
+-	if [ $(/usr/bin/id -u) -eq 0 ]; then
++	if [ $(id -u) -eq 0 ]; then
+		INSTALLDIR="$PLUGIN_PATH"
+
+	# Use environment variable (only if it doesn't point to the global directory)
+@@ -594,7 +594,7 @@
+	fi
+
+	# Ensure the signature is valid, extract the content
+-	if ! @@GPG@@ --batch --no-default-keyring --keyring "$PIPELIGHT_SHARE_PATH/sig-install-dependency.gpg" --decrypt "$tmpfile" > "$decfile"; then
++	if ! @@GPG@@ --homedir /tmp --batch --no-default-keyring --keyring "$PIPELIGHT_SHARE_PATH/sig-install-dependency.gpg" --decrypt "$tmpfile" > "$decfile"; then
+		rm "$tmpfile"
+		rm "$decfile"
+		echo ""
+@@ -630,24 +630,10 @@
+	return 0
+ }
+
+-# Use fetch on FreeBSD if wget is not available
+-if command -v wget >/dev/null 2>&1; then
+-	download_file()
+-	{
+-		wget -O "$1" "$2"
+-	}
+-elif command -v fetch >/dev/null 2>&1; then
+-	download_file()
+-	{
+-		fetch -o "$1" "$2"
+-	}
+-else
+-	download_file()
+-	{
+-		echo "ERROR: Could neither find wget nor fetch. Unable to download file!" >&2
+-		return 1
+-	}
+-fi
++download_file()
++{
++	curl --cacert /etc/ssl/certs/ca-certificates.crt -o "$1" "$2"
++}
+
+ # Use shasum instead of sha256sum on MacOS / *BSD
+ if ! command -v sha256sum >/dev/null 2>&1 && command -v shasum >/dev/null 2>&1; then
+diff -urN pipelight.old/configure pipelight.new/configure
+--- pipelight.old/configure	2014-07-19 22:53:02.000000000 +0200
++++ pipelight.new/configure	2014-07-26 23:52:13.690881447 +0200
+@@ -66,12 +66,8 @@
+ datadir=""
+ libdir=""
+ mandir=""
+-bash_interp="$(which bash)"
+-if which gpg &> /dev/null; then
+-	gpg_exec="$(which gpg)"
+-else
+-	gpg_exec="/usr/bin/gpg"
+-fi
++bash_interp=bash
++gpg_exec=gpg
+ moz_plugin_path=""
+ gcc_runtime_dlls=""
+ so_mode="0644"
+diff -urN pipelight.old/share/install-dependency pipelight.new/share/install-dependency
+--- pipelight.old/share/install-dependency	2014-07-19 22:53:02.000000000 +0200
++++ pipelight.new/share/install-dependency	2014-07-26 23:26:18.431938546 +0200
+@@ -734,42 +734,14 @@
+	return 0
+ }
+
+-# Use fetch on FreeBSD if wget is not available
+-if command -v wget >/dev/null 2>&1; then
+-	download_file()
+-	{
+-		wget -O "$1" "$2"
+-	}
+-	get_download_size()
+-	{
+-		local filesize="$(wget -O- "$1" --spider --server-response 2>&1 | sed -ne '/Content-Length/{s/.*: //;p}')"
+-		local re='^[0-9]+$'
+-		if [[ "$filesize" -ne "0" ]] && [[ "$filesize" =~ $re ]]; then
+-			echo "$(($filesize/(1024*1024)))"
+-		else
+-			echo "N/A"
+-		fi
+-	}
+-elif command -v fetch >/dev/null 2>&1; then
+-	download_file()
+-	{
+-		fetch -o "$1" "$2"
+-	}
+-	get_download_size()
+-	{
+-		echo "N/A"
+-	}
+-else
+-	download_file()
+-	{
+-		echo "ERROR: Could neither find wget nor fetch. Unable to download file!" >&2
+-		return 1
+-	}
+-	get_download_size()
+-	{
+-		echo "N/A"
+-	}
+-fi
++download_file()
++{
++	curl --cacert /etc/ssl/certs/ca-certificates.crt -o "$1" "$2"
++}
++get_download_size()
++{
++	echo "N/A"
++}
+
+ # Use shasum instead of sha256sum on MacOS / *BSD
+ if ! command -v sha256sum >/dev/null 2>&1 && command -v shasum >/dev/null 2>&1; then
diff --git a/pkgs/by-name/pi/pipelight/wine-6.13-new-args.patch b/pkgs/by-name/pi/pipelight/wine-6.13-new-args.patch
new file mode 100644
index 000000000000..b67af621f64f
--- /dev/null
+++ b/pkgs/by-name/pi/pipelight/wine-6.13-new-args.patch
@@ -0,0 +1,42 @@
+diff --git a/src/windows/pluginloader/apihook.c b/src/windows/pluginloader/apihook.c
+index 80bf726..6b80f70 100644
+--- a/src/windows/pluginloader/apihook.c
++++ b/src/windows/pluginloader/apihook.c
+@@ -42,7 +42,9 @@
+ #include "common/common.h"
+ #include "pluginloader.h"
+ 
++#define new cnew
+ #include <windows.h>							// for PVOID and other types
++#undef new
+ #include <string.h>								// for memset
+ 
+ void* patchDLLExport(PVOID ModuleBase, const char* functionName, void* newFunctionPtr){
+diff --git a/src/windows/pluginloader/npnfunctions.c b/src/windows/pluginloader/npnfunctions.c
+index e4e38aa..19f29d5 100644
+--- a/src/windows/pluginloader/npnfunctions.c
++++ b/src/windows/pluginloader/npnfunctions.c
+@@ -41,7 +41,9 @@
+ #include "common/common.h"
+ #include "pluginloader.h"
+ 
++#define new cnew
+ #include <windows.h>
++#undef new
+ 
+ /* Shockwave sometimes calls the function with a wrong instance? Is this a wine bug? */
+ NPP shockwaveInstanceBug = NULL;
+diff --git a/src/windows/pluginloader/pluginloader.c b/src/windows/pluginloader/pluginloader.c
+index 8f1170a..99dbceb 100644
+--- a/src/windows/pluginloader/pluginloader.c
++++ b/src/windows/pluginloader/pluginloader.c
+@@ -50,7 +50,9 @@
+ #include "pluginloader.h"
+ #include "apihook.h"
+ 
++#define new cnew
+ #include <windows.h>
++#undef new
+ #include <objbase.h>							// for CoInitializeEx
+ #include <GL/gl.h>
+ 
diff --git a/pkgs/by-name/pi/pipelight/wine-7.10-ControlMask.patch b/pkgs/by-name/pi/pipelight/wine-7.10-ControlMask.patch
new file mode 100644
index 000000000000..87280d17788a
--- /dev/null
+++ b/pkgs/by-name/pi/pipelight/wine-7.10-ControlMask.patch
@@ -0,0 +1,26 @@
+diff --git a/src/windows/pluginloader/pluginloader.c b/src/windows/pluginloader/pluginloader.c
+index 751e072..7a4589d 100644
+--- a/src/windows/pluginloader/pluginloader.c
++++ b/src/windows/pluginloader/pluginloader.c
+@@ -190,7 +190,7 @@ static inline WPARAM wParamFromX11State(uint32_t state){
+ 	if (state & Button3Mask) wParam |= MK_RBUTTON;
+ 	if (state & Button2Mask) wParam |= MK_MBUTTON;
+ 	if (state & ShiftMask)   wParam |= MK_SHIFT;
+-	if (state & ControlMask) wParam |= MK_CONTROL;
++	if (state & ControlMask_) wParam |= MK_CONTROL;
+ 	return wParam;
+ }
+ 
+diff --git a/src/windows/pluginloader/pluginloader.h b/src/windows/pluginloader/pluginloader.h
+index ffe89a7..a1ebabc 100644
+--- a/src/windows/pluginloader/pluginloader.h
++++ b/src/windows/pluginloader/pluginloader.h
+@@ -149,7 +149,7 @@ typedef unsigned long int XID;
+ 
+ #define ShiftMask	(1<<0)
+ #define LockMask	(1<<1)
+-#define ControlMask	(1<<2)
++#define ControlMask_	(1<<2)
+ #define Button1Mask	(1<<8)
+ #define Button2Mask	(1<<9)
+ #define Button3Mask	(1<<10)
diff --git a/pkgs/tools/misc/pipelight/default.nix b/pkgs/tools/misc/pipelight/default.nix
deleted file mode 100644
index fc02f9e2a040..000000000000
--- a/pkgs/tools/misc/pipelight/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bash,
-  cabextract,
-  curl,
-  gnupg,
-  libx11,
-  libGLU,
-  libGL,
-  wine-staging,
-}:
-
-let
-  wine_custom = wine-staging;
-
-  mozillaPluginPath = "/lib/mozilla/plugins";
-
-in
-stdenv.mkDerivation rec {
-
-  version = "0.2.8.2";
-
-  pname = "pipelight";
-
-  src = fetchurl {
-    url = "https://bitbucket.org/mmueller2012/pipelight/get/v${version}.tar.gz";
-    sha256 = "1kyy6knkr42k34rs661r0f5sf6l1s2jdbphdg89n73ynijqmzjhk";
-  };
-
-  buildInputs = [
-    wine_custom
-    libx11
-    libGLU
-    libGL
-    curl
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
-
-  patches = [
-    ./pipelight.patch
-    ./wine-6.13-new-args.patch
-    # https://source.winehq.org/git/wine.git/commit/cf4a781e987a98a8d48610362a20a320c4a1016d
-    # adds ControlMask as a static variable.
-    ./wine-7.10-ControlMask.patch
-  ];
-
-  configurePhase = ''
-    patchShebangs .
-    ./configure \
-      --prefix=$out \
-      --moz-plugin-path=$out/${mozillaPluginPath} \
-      --wine-path=${wine_custom} \
-      --gpg-exec=${gnupg}/bin/gpg \
-      --bash-interp=${bash}/bin/bash \
-      --downloader=${curl.bin}/bin/curl
-      $configureFlags
-  '';
-
-  passthru = {
-    mozillaPlugin = mozillaPluginPath;
-    wine = wine_custom;
-  };
-
-  postInstall = ''
-    $out/bin/pipelight-plugin --create-mozilla-plugins
-  '';
-
-  preFixup = ''
-    substituteInPlace $out/share/pipelight/install-dependency \
-      --replace cabextract ${cabextract}/bin/cabextract
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "http://pipelight.net/";
-    license = with lib.licenses; [
-      mpl11
-      gpl2Only
-      lgpl21
-    ];
-    description = "Wrapper for using Windows plugins in Linux browsers";
-    maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    mainProgram = "pipelight-plugin";
-  };
-}
diff --git a/pkgs/tools/misc/pipelight/pipelight.patch b/pkgs/tools/misc/pipelight/pipelight.patch
deleted file mode 100644
index fc6666f8f12b..000000000000
--- a/pkgs/tools/misc/pipelight/pipelight.patch
+++ /dev/null
@@ -1,122 +0,0 @@
-diff -urN pipelight.old/bin/pipelight-plugin.in pipelight.new/bin/pipelight-plugin.in
---- pipelight.old/bin/pipelight-plugin.in	2014-07-19 22:53:02.000000000 +0200
-+++ pipelight.new/bin/pipelight-plugin.in	2014-07-27 00:02:39.275834030 +0200
-@@ -92,7 +92,7 @@
-	PLUGIN_PATH=$(realpath "$PLUGIN_PATH")
-
-	# Global installation
--	if [ $(/usr/bin/id -u) -eq 0 ]; then
-+	if [ $(id -u) -eq 0 ]; then
-		INSTALLDIR="$PLUGIN_PATH"
-
-	# Use environment variable (only if it doesn't point to the global directory)
-@@ -594,7 +594,7 @@
-	fi
-
-	# Ensure the signature is valid, extract the content
--	if ! @@GPG@@ --batch --no-default-keyring --keyring "$PIPELIGHT_SHARE_PATH/sig-install-dependency.gpg" --decrypt "$tmpfile" > "$decfile"; then
-+	if ! @@GPG@@ --homedir /tmp --batch --no-default-keyring --keyring "$PIPELIGHT_SHARE_PATH/sig-install-dependency.gpg" --decrypt "$tmpfile" > "$decfile"; then
-		rm "$tmpfile"
-		rm "$decfile"
-		echo ""
-@@ -630,24 +630,10 @@
-	return 0
- }
-
--# Use fetch on FreeBSD if wget is not available
--if command -v wget >/dev/null 2>&1; then
--	download_file()
--	{
--		wget -O "$1" "$2"
--	}
--elif command -v fetch >/dev/null 2>&1; then
--	download_file()
--	{
--		fetch -o "$1" "$2"
--	}
--else
--	download_file()
--	{
--		echo "ERROR: Could neither find wget nor fetch. Unable to download file!" >&2
--		return 1
--	}
--fi
-+download_file()
-+{
-+	curl --cacert /etc/ssl/certs/ca-certificates.crt -o "$1" "$2"
-+}
-
- # Use shasum instead of sha256sum on MacOS / *BSD
- if ! command -v sha256sum >/dev/null 2>&1 && command -v shasum >/dev/null 2>&1; then
-diff -urN pipelight.old/configure pipelight.new/configure
---- pipelight.old/configure	2014-07-19 22:53:02.000000000 +0200
-+++ pipelight.new/configure	2014-07-26 23:52:13.690881447 +0200
-@@ -66,12 +66,8 @@
- datadir=""
- libdir=""
- mandir=""
--bash_interp="$(which bash)"
--if which gpg &> /dev/null; then
--	gpg_exec="$(which gpg)"
--else
--	gpg_exec="/usr/bin/gpg"
--fi
-+bash_interp=bash
-+gpg_exec=gpg
- moz_plugin_path=""
- gcc_runtime_dlls=""
- so_mode="0644"
-diff -urN pipelight.old/share/install-dependency pipelight.new/share/install-dependency
---- pipelight.old/share/install-dependency	2014-07-19 22:53:02.000000000 +0200
-+++ pipelight.new/share/install-dependency	2014-07-26 23:26:18.431938546 +0200
-@@ -734,42 +734,14 @@
-	return 0
- }
-
--# Use fetch on FreeBSD if wget is not available
--if command -v wget >/dev/null 2>&1; then
--	download_file()
--	{
--		wget -O "$1" "$2"
--	}
--	get_download_size()
--	{
--		local filesize="$(wget -O- "$1" --spider --server-response 2>&1 | sed -ne '/Content-Length/{s/.*: //;p}')"
--		local re='^[0-9]+$'
--		if [[ "$filesize" -ne "0" ]] && [[ "$filesize" =~ $re ]]; then
--			echo "$(($filesize/(1024*1024)))"
--		else
--			echo "N/A"
--		fi
--	}
--elif command -v fetch >/dev/null 2>&1; then
--	download_file()
--	{
--		fetch -o "$1" "$2"
--	}
--	get_download_size()
--	{
--		echo "N/A"
--	}
--else
--	download_file()
--	{
--		echo "ERROR: Could neither find wget nor fetch. Unable to download file!" >&2
--		return 1
--	}
--	get_download_size()
--	{
--		echo "N/A"
--	}
--fi
-+download_file()
-+{
-+	curl --cacert /etc/ssl/certs/ca-certificates.crt -o "$1" "$2"
-+}
-+get_download_size()
-+{
-+	echo "N/A"
-+}
-
- # Use shasum instead of sha256sum on MacOS / *BSD
- if ! command -v sha256sum >/dev/null 2>&1 && command -v shasum >/dev/null 2>&1; then
diff --git a/pkgs/tools/misc/pipelight/wine-6.13-new-args.patch b/pkgs/tools/misc/pipelight/wine-6.13-new-args.patch
deleted file mode 100644
index b67af621f64f..000000000000
--- a/pkgs/tools/misc/pipelight/wine-6.13-new-args.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/src/windows/pluginloader/apihook.c b/src/windows/pluginloader/apihook.c
-index 80bf726..6b80f70 100644
---- a/src/windows/pluginloader/apihook.c
-+++ b/src/windows/pluginloader/apihook.c
-@@ -42,7 +42,9 @@
- #include "common/common.h"
- #include "pluginloader.h"
- 
-+#define new cnew
- #include <windows.h>							// for PVOID and other types
-+#undef new
- #include <string.h>								// for memset
- 
- void* patchDLLExport(PVOID ModuleBase, const char* functionName, void* newFunctionPtr){
-diff --git a/src/windows/pluginloader/npnfunctions.c b/src/windows/pluginloader/npnfunctions.c
-index e4e38aa..19f29d5 100644
---- a/src/windows/pluginloader/npnfunctions.c
-+++ b/src/windows/pluginloader/npnfunctions.c
-@@ -41,7 +41,9 @@
- #include "common/common.h"
- #include "pluginloader.h"
- 
-+#define new cnew
- #include <windows.h>
-+#undef new
- 
- /* Shockwave sometimes calls the function with a wrong instance? Is this a wine bug? */
- NPP shockwaveInstanceBug = NULL;
-diff --git a/src/windows/pluginloader/pluginloader.c b/src/windows/pluginloader/pluginloader.c
-index 8f1170a..99dbceb 100644
---- a/src/windows/pluginloader/pluginloader.c
-+++ b/src/windows/pluginloader/pluginloader.c
-@@ -50,7 +50,9 @@
- #include "pluginloader.h"
- #include "apihook.h"
- 
-+#define new cnew
- #include <windows.h>
-+#undef new
- #include <objbase.h>							// for CoInitializeEx
- #include <GL/gl.h>
- 
diff --git a/pkgs/tools/misc/pipelight/wine-7.10-ControlMask.patch b/pkgs/tools/misc/pipelight/wine-7.10-ControlMask.patch
deleted file mode 100644
index 87280d17788a..000000000000
--- a/pkgs/tools/misc/pipelight/wine-7.10-ControlMask.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/windows/pluginloader/pluginloader.c b/src/windows/pluginloader/pluginloader.c
-index 751e072..7a4589d 100644
---- a/src/windows/pluginloader/pluginloader.c
-+++ b/src/windows/pluginloader/pluginloader.c
-@@ -190,7 +190,7 @@ static inline WPARAM wParamFromX11State(uint32_t state){
- 	if (state & Button3Mask) wParam |= MK_RBUTTON;
- 	if (state & Button2Mask) wParam |= MK_MBUTTON;
- 	if (state & ShiftMask)   wParam |= MK_SHIFT;
--	if (state & ControlMask) wParam |= MK_CONTROL;
-+	if (state & ControlMask_) wParam |= MK_CONTROL;
- 	return wParam;
- }
- 
-diff --git a/src/windows/pluginloader/pluginloader.h b/src/windows/pluginloader/pluginloader.h
-index ffe89a7..a1ebabc 100644
---- a/src/windows/pluginloader/pluginloader.h
-+++ b/src/windows/pluginloader/pluginloader.h
-@@ -149,7 +149,7 @@ typedef unsigned long int XID;
- 
- #define ShiftMask	(1<<0)
- #define LockMask	(1<<1)
--#define ControlMask	(1<<2)
-+#define ControlMask_	(1<<2)
- #define Button1Mask	(1<<8)
- #define Button2Mask	(1<<9)
- #define Button3Mask	(1<<10)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 482e12986ad6..32ff1d1662c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7239,11 +7239,6 @@ with pkgs;
     physfs
     ;
 
-  pipelight = callPackage ../tools/misc/pipelight {
-    stdenv = stdenv_32bit;
-    wine-staging = pkgsi686Linux.wine-staging;
-  };
-
   place-cursor-at = haskell.lib.compose.justStaticExecutables haskellPackages.place-cursor-at;
 
   podofo = podofo_1_0;
