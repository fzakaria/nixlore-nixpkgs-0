From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: 10.0.4 -> 10.0.6
Date: Thu, 15 Oct 2026 13:42:41 +0000
Message-ID: <574462.patch.5a764208e291@nixpkgs.nixlore.dev>
In-Reply-To: <574462@nixpkgs.nixlore.dev>
References: <574462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574462/commits/5a764208e29119a77807a357da4cbfad1e960a86
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The avoid-xulrunner-fetch.patch needed adjustments to apply again.
To include the fix for clicking sounds with "Read Aloud" on macOS 27, we
also have to download an additional tarball from Zotero, which provides
a modified libmozglue.dylib.
---
 .../zo/zotero/avoid-xulrunner-fetch.patch     | 55 ++++++++++++-------
 pkgs/by-name/zo/zotero/package.nix            | 13 ++++-
 2 files changed, 46 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/avoid-xulrunner-fetch.patch b/pkgs/by-name/zo/zotero/avoid-xulrunner-fetch.patch
index b0761e4a8c41..9114fb2870e5 100644
--- a/pkgs/by-name/zo/zotero/avoid-xulrunner-fetch.patch
+++ b/pkgs/by-name/zo/zotero/avoid-xulrunner-fetch.patch
@@ -1,8 +1,8 @@
 diff --git a/app/scripts/fetch_xulrunner b/app/scripts/fetch_xulrunner
-index 30c3a9073d..aa953744f8 100755
+index 73c6d35b41..595c06a212 100755
 --- a/app/scripts/fetch_xulrunner
 +++ b/app/scripts/fetch_xulrunner
-@@ -148,15 +148,6 @@ function modify_omni {
+@@ -155,15 +155,6 @@ function modify_omni {
  	# Continue using app.update.auto in prefs.js on Windows
  	replace_line 'PER_INSTALLATION_PREFS_PLATFORMS = \["win"\]' 'PER_INSTALLATION_PREFS_PLATFORMS = []' modules/UpdateUtils.sys.mjs
  	
@@ -18,7 +18,7 @@ index 30c3a9073d..aa953744f8 100755
  	# Avoid console warning about resource://gre/modules/FxAccountsCommon.js
  	replace_line 'const logins = this._data.logins;' 'const logins = this._data.logins; if (this._data.logins.length != -1) return;' modules/LoginStore.sys.mjs
  	
-@@ -506,70 +497,9 @@ cd xulrunner
+@@ -555,85 +546,9 @@ cd xulrunner
  
  if [ $BUILD_MAC == 1 ]; then
  	GECKO_VERSION="$GECKO_VERSION_MAC"
@@ -45,27 +45,42 @@ index 30c3a9073d..aa953744f8 100755
 -	echo
 -	rm -rf MacOS
 -	if [ -n "$custom_components_hash_mac" ]; then
--		if [ -e "Firefox $GECKO_VERSION MacOS.zip" ]; then
--			echo "Using Firefox $GECKO_VERSION MacOS.zip"
--			unzip "Firefox $GECKO_VERSION MacOS.zip"
+-		tarfile="Firefox $GECKO_VERSION MacOS.tar.xz"
+-		if [[ "$(uname)" = "Darwin" ]]; then
+-			shasum="shasum -a 256"
 -		else
+-			shasum=sha256sum
+-		fi
+-
+-		download_components() {
 -			echo "Downloading custom Firefox components"
 -			echo
--			curl -o MacOS.tar.xz "${custom_components_url}mac/$custom_components_hash_mac.tar.xz"
--			
--			# Verify hash
--			if [[ "`uname`" = "Darwin" ]]; then
--				shasum="shasum -a 256"
--			else
--				shasum=sha256sum
--			fi
--			echo
--			echo "$custom_components_hash_mac  MacOS.tar.xz" | $shasum -c -
+-			curl -fo "$tarfile" "${custom_components_url}mac/$custom_components_hash_mac.tar.xz"
+-		}
+-
+-		verify_components_hash() {
+-			echo "$custom_components_hash_mac  $tarfile" | $shasum -c -
+-		}
+-
+-		if [ ! -e "$tarfile" ]; then
+-			download_components
+-		fi
+-
+-		# Verify hash
+-		echo
+-		if ! verify_components_hash; then
+-			echo "SHA hash mismatch. Redownloading custom Firefox components…"
+-			rm -f "$tarfile"
+-			download_components
 -			echo
--			
--			tar xvf MacOS.tar.xz
+-			if ! verify_components_hash; then
+-				echo "Hash still doesn't match. Aborting."
+-				exit 1
+-			fi
 -		fi
 -		echo
+-		tar xvf "$tarfile"
+-		echo
 -	fi
 -	
  	pushd Firefox.app/Contents/Resources
@@ -89,7 +104,7 @@ index 30c3a9073d..aa953744f8 100755
  fi
  
  if [ $BUILD_WIN == 1 ]; then
-@@ -709,9 +639,6 @@ if [ $BUILD_WIN == 1 ]; then
+@@ -773,9 +688,6 @@ if [ $BUILD_WIN == 1 ]; then
  fi
  
  if [ $BUILD_LINUX == 1 ]; then
@@ -99,7 +114,7 @@ index 30c3a9073d..aa953744f8 100755
  	if [[ -n $arch ]]; then
  		arch_list=("$arch")
  	else
-@@ -719,33 +646,11 @@ if [ $BUILD_LINUX == 1 ]; then
+@@ -783,33 +695,11 @@ if [ $BUILD_LINUX == 1 ]; then
  	fi
  	for arch in "${arch_list[@]}"; do
  		xdir="firefox-linux-$arch"
diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index fd5722b14aa7..7ee24d84df34 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   buildNpmPackage,
   darwin,
   callPackage,
@@ -34,15 +35,21 @@ let
 
   firefox = callPackage ./firefox-esr-140-bin.nix { };
 
+  # Custom Firefox components (currently libmozglue.dylib) that Zotero overlays on macOS.
+  firefoxCustomComponentsMac = fetchurl {
+    url = "https://download.zotero.org/dev/firefox-components/mac/15e328615e53f1c37374f44567f108affcf80cfdc07b100da159a5aed15d9b59.tar.xz";
+    hash = "sha256-FeMoYV5T8cNzdPRFZ/EIr/z4DP3AexANoVmlrtFdm1k=";
+  };
+
   pname = "zotero";
-  version = "10.0.4";
+  version = "10.0.6";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "zotero";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-vevcTBWo4o2K7ibg+FOetx07EyH3k1V2I43UF2tQrRU=";
+    hash = "sha256-x3Y+rDhfhAA54MgTRQeME8eAjfmWKuz7XitdUrCjEoQ=";
   };
 
   pdf-js = buildNpmPackage {
@@ -256,6 +263,8 @@ buildNpmPackage (finalAttrs: {
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       cp -r "${firefox}/Applications/Firefox ESR.app" app/xulrunner/Firefox.app
+      # Provides app/xulrunner/MacOS/, which build.sh overlays onto Zotero.app
+      tar xf ${firefoxCustomComponentsMac} -C app/xulrunner/
     ''
     + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       cp -r "${firefox}/lib/${firefox.libName}" "app/xulrunner/firefox-${stdenv.hostPlatform.parsed.kernel.name}-${
