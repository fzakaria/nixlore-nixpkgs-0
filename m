From: "ikcii" <ikcikor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiosource: 1.4 -> 1.5
Date: Wed, 18 Mar 2026 00:19:19 +0000
Message-ID: <500868.patch.890ae29cb89d@nixpkgs.nixlore.dev>
In-Reply-To: <500868@nixpkgs.nixlore.dev>
References: <500868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500868/commits/890ae29cb89d426c6d30b8b00c10e08f8e406c74
X-GitHub-Login: ikcii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/au/audiosource/adb-args-fix.patch | 16 ++++
 pkgs/by-name/au/audiosource/package.nix       | 12 +--
 .../unused-logic-removal-and-args-fix.patch   | 82 -----------------
 .../au/audiosource/unused-logic-removal.patch | 89 +++++++++++++++++++
 4 files changed, 112 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/au/audiosource/adb-args-fix.patch
 delete mode 100644 pkgs/by-name/au/audiosource/unused-logic-removal-and-args-fix.patch
 create mode 100644 pkgs/by-name/au/audiosource/unused-logic-removal.patch

diff --git a/pkgs/by-name/au/audiosource/adb-args-fix.patch b/pkgs/by-name/au/audiosource/adb-args-fix.patch
new file mode 100644
index 000000000000..a30cf3da8a66
--- /dev/null
+++ b/pkgs/by-name/au/audiosource/adb-args-fix.patch
@@ -0,0 +1,16 @@
+diff --git a/audiosource b/audiosource
+index e2f034c..b6efc34 100755
+--- a/audiosource
++++ b/audiosource
+@@ -82,9 +82,9 @@ install() {
+ 
+ 	echo '[+] Installing Audio Source'
+ 
+-	adb install -rtg "$AUDIOSOURCE_APK" || {
++	adb install -r -t -g "$AUDIOSOURCE_APK" || {
+ 		adb uninstall "$AUDIOSOURCE_PKG"
+-		adb install -tg "$AUDIOSOURCE_APK"
++		adb install -t -g "$AUDIOSOURCE_APK"
+ 	}
+ }
+ 
diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
index 18aebf5b35fc..e12e15482b1f 100644
--- a/pkgs/by-name/au/audiosource/package.nix
+++ b/pkgs/by-name/au/audiosource/package.nix
@@ -13,18 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "audiosource";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "gdzx";
     repo = "audiosource";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SlX8gjs7X5jfoeU6pyk4n8f6oMJgneGVt0pmFs48+mQ=";
+    hash = "sha256-npN7V1svKaxCfsZBvmfm7T/UJsAQ4hQM3RN+tpK5cms=";
   };
 
   patches = [
-    # Removes build-related logic from the script that is unused in the package and fixes a small bug with adb args on new Android versions
-    ./unused-logic-removal-and-args-fix.patch
+    # Removes build-related logic from the script that is unused in the package
+    ./unused-logic-removal.patch
+    # Fixes a small bug with adb args on new Android versions
+    ./adb-args-fix.patch
   ];
 
   postPatch = ''
@@ -62,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.apk = fetchurl {
     url = "https://github.com/gdzx/audiosource/releases/download/v${finalAttrs.version}/audiosource.apk";
-    hash = "sha256-vDIF+NZ3JgTT67Dem4qeajWsA5m/MFt2nRDpWUqC9aU=";
+    hash = "sha256:cd48532829f41060d3c9909daa5563a669394eb9dd00baf303b6db1b5b2db1fa";
   };
 
   meta = {
diff --git a/pkgs/by-name/au/audiosource/unused-logic-removal-and-args-fix.patch b/pkgs/by-name/au/audiosource/unused-logic-removal-and-args-fix.patch
deleted file mode 100644
index 3a8b331c432f..000000000000
--- a/pkgs/by-name/au/audiosource/unused-logic-removal-and-args-fix.patch
+++ /dev/null
@@ -1,82 +0,0 @@
-diff --git a/audiosource b/audiosource
-index b06127a..0bccddf 100755
---- a/audiosource
-+++ b/audiosource
-@@ -2,15 +2,7 @@
- 
- set -eu
- 
--AUDIOSOURCE_PROFILE=${AUDIOSOURCE_PROFILE:-debug}
--
--if [ "$AUDIOSOURCE_PROFILE" = 'release' ]; then
--	AUDIOSOURCE_DEFAULT_APK=app/build/outputs/apk/release/app-release.apk
--else
--	AUDIOSOURCE_DEFAULT_APK=app/build/outputs/apk/debug/app-debug.apk
--fi
--
--AUDIOSOURCE_APK=${AUDIOSOURCE_APK:-"$AUDIOSOURCE_DEFAULT_APK"}
-+AUDIOSOURCE_APK=${AUDIOSOURCE_APK:-"@apkPath@"}
- ANDROID_SERIAL=${ANDROID_SERIAL:-}
- 
- PYSOCAT="$(cat <<EOF
-@@ -81,22 +73,12 @@ install() {
- 
- 	echo '[+] Installing Audio Source'
- 
--	adb install -rtg "$AUDIOSOURCE_APK" || {
-+	adb install -r -t -g "$AUDIOSOURCE_APK" || {
- 		adb uninstall fr.dzx.audiosource
--		adb install -tg "$AUDIOSOURCE_APK"
-+		adb install -t -g "$AUDIOSOURCE_APK"
- 	}
- }
- 
--_release() {
--	AUDIOSOURCE_PROFILE=release
--	AUDIOSOURCE_APK=app/build/outputs/apk/release/app-release.apk
--
--	build
--
--	cp -a "$AUDIOSOURCE_APK" audiosource.apk
--	sha256sum audiosource.apk > audiosource.apk.sha256
--}
--
- _unload() {
- 	for id in `pactl list modules short | sed -n "/module-pipe-source\tsource_name=$AUDIOSOURCE_NAME/p" | cut -f1`; do
- 		pactl unload-module "$id"
-@@ -146,7 +128,7 @@ volume() {
- 
- main_help() {
- 	cat <<-EOF
--		Usage: ./audiosource [-s SERIAL] COMMAND [ARGS...]
-+		Usage: audiosource [-s SERIAL] COMMAND [ARGS...]
- 
- 		Options:
- 
-@@ -154,15 +136,13 @@ main_help() {
- 
- 		Commands:
- 
--		   build         Build Audio Source APK (default: debug)
--		   install       Install Audio Source to Android device (default: debug)
-+		   install       Install Audio Source to Android device
- 		   run           Run Audio Source and start forwarding
- 		   volume LEVEL  Set volume to LEVEL (for example, 250%)
- 
- 		Environment:
- 
--		   AUDIOSOURCE_APK      APK path (default: app/build/outputs/apk/\$profile/app-\$profile.apk)
--		   AUDIOSOURCE_PROFILE  Build profile (debug or release, default: build)
-+		   AUDIOSOURCE_APK      APK path (default: @apkPath@)
- 		   AUDIOSOURCE_NAME     Name of the PulseAudio source (default: android-<serial-hash>)
- 		   ANDROID_SERIAL       Device serial number to connect to (default: unset)
- 	EOF
-@@ -200,7 +180,7 @@ main() {
- 	shift
- 
- 	case "$cmd" in
--		build|install|run|volume|_release)
-+		install|run|volume)
- 			"$cmd" "$@"
- 			;;
- 		*)
diff --git a/pkgs/by-name/au/audiosource/unused-logic-removal.patch b/pkgs/by-name/au/audiosource/unused-logic-removal.patch
new file mode 100644
index 000000000000..0c879dc72a18
--- /dev/null
+++ b/pkgs/by-name/au/audiosource/unused-logic-removal.patch
@@ -0,0 +1,89 @@
+diff --git a/audiosource b/audiosource
+index e2f034c..787076e 100755
+--- a/audiosource
++++ b/audiosource
+@@ -2,15 +2,7 @@
+ 
+ set -eu
+ 
+-AUDIOSOURCE_PROFILE=${AUDIOSOURCE_PROFILE:-debug}
+-
+-if [ "$AUDIOSOURCE_PROFILE" = 'release' ]; then
+-	AUDIOSOURCE_DEFAULT_APK=app/build/outputs/apk/release/app-release.apk
+-else
+-	AUDIOSOURCE_DEFAULT_APK=app/build/outputs/apk/debug/app-debug.apk
+-fi
+-
+-AUDIOSOURCE_APK=${AUDIOSOURCE_APK:-"$AUDIOSOURCE_DEFAULT_APK"}
++AUDIOSOURCE_APK=${AUDIOSOURCE_APK:-"@apkPath@"}
+ AUDIOSOURCE_PKG='fr.dzx.audiosource'
+ ANDROID_SERIAL=${ANDROID_SERIAL:-}
+ 
+@@ -57,14 +49,6 @@ if __name__ == '__main__':
+ EOF
+ )"
+ 
+-build() {
+-	if [ "$AUDIOSOURCE_PROFILE" = 'release' ]; then
+-		./gradlew assembleRelease
+-	else
+-		./gradlew assembleDebug
+-	fi
+-}
+-
+ install() {
+ 	if ! command -v adb &> /dev/null; then
+ 		echo "Error: adb not found"
+@@ -88,16 +72,6 @@ install() {
+ 	}
+ }
+ 
+-_release() {
+-	AUDIOSOURCE_PROFILE=release
+-	AUDIOSOURCE_APK=app/build/outputs/apk/release/app-release.apk
+-
+-	build
+-
+-	cp -a "$AUDIOSOURCE_APK" audiosource.apk
+-	sha256sum audiosource.apk > audiosource.apk.sha256
+-}
+-
+ _unload() {
+ 	for id in `pactl list modules short | sed -n "/module-pipe-source\tsource_name=$AUDIOSOURCE_NAME/p" | cut -f1`; do
+ 		pactl unload-module "$id"
+@@ -189,7 +163,7 @@ volume() {
+ 
+ main_help() {
+ 	cat <<-EOF
+-		Usage: ./audiosource [-s SERIAL] COMMAND [ARGS...]
++		Usage: audiosource [-s SERIAL] COMMAND [ARGS...]
+ 
+ 		Options:
+ 
+@@ -197,7 +171,6 @@ main_help() {
+ 
+ 		Commands:
+ 
+-		   build         Build Audio Source APK
+ 		   install       Install Audio Source to Android device
+ 		   run [-r]      Run Audio Source and start forwarding
+ 		                 (-r will automatically restart)
+@@ -205,8 +178,7 @@ main_help() {
+ 
+ 		Environment:
+ 
+-		   AUDIOSOURCE_APK      APK path (default: app/build/outputs/apk/\$profile/app-\$profile.apk)
+-		   AUDIOSOURCE_PROFILE  Build profile (debug or release, default: build)
++		   AUDIOSOURCE_APK      APK path (default: @apkPath@)
+ 		   AUDIOSOURCE_NAME     Name of the PulseAudio source (default: android-<serial-hash>)
+ 		   ANDROID_SERIAL       Device serial number to connect to (default: unset)
+ 	EOF
+@@ -244,7 +216,7 @@ main() {
+ 	shift
+ 
+ 	case "$cmd" in
+-		build|install|run|volume|_release)
++		install|run|volume)
+ 			"$cmd" "$@"
+ 			;;
+ 		*)
