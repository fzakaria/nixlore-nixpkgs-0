From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] pinentry_mac: remove xcbuild dependency
Date: Mon, 04 May 2026 09:23:34 +0000
Message-ID: <516396.patch.4649417945b3@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/4649417945b3252148eebddcaab952ad6a51e2d1
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-with-xcbuild-plistbuddy.patch         | 21 -------------------
 pkgs/tools/security/pinentry/mac.nix          | 11 ++++------
 2 files changed, 4 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/tools/security/pinentry/fix-with-xcbuild-plistbuddy.patch

diff --git a/pkgs/tools/security/pinentry/fix-with-xcbuild-plistbuddy.patch b/pkgs/tools/security/pinentry/fix-with-xcbuild-plistbuddy.patch
deleted file mode 100644
index 3af1da2319de..000000000000
--- a/pkgs/tools/security/pinentry/fix-with-xcbuild-plistbuddy.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/macosx/copyInfoPlist.sh b/macosx/copyInfoPlist.sh
-index f366665153..dfd9511e79 100755
---- a/macosx/copyInfoPlist.sh
-+++ b/macosx/copyInfoPlist.sh
-@@ -20,9 +20,10 @@
- cp "$1" "$dest" || exit 1
- 
- 
--/usr/libexec/PlistBuddy \
--	-c "Set CommitHash '${COMMIT_HASH:--}'" \
--	-c "Set BuildNumber '${BUILD_NUMBER:-0}'" \
--	-c "Set CFBundleVersion '${BUILD_VERSION:-0n}'" \
--	-c "Set CFBundleShortVersionString '$VERSION'" \
--	"$dest" || exit 1
-+PlistBuddy "$dest" <<EOF || exit 1
-+    Set CommitHash "${COMMIT_HASH:--}"
-+    Set BuildNumber "${BUILD_NUMBER:-0}"
-+    Set CFBundleVersion "${BUILD_VERSION:-0n}"
-+    Set CFBundleShortVersionString "$VERSION"
-+    Save
-+EOF
diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 17978b0ae856..6b354ef48d23 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -7,9 +7,9 @@
   libgpg-error,
   makeBinaryWrapper,
   texinfo,
-  xcbuild,
   common-updater-scripts,
   writers,
+  re-plistbuddy,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,9 +28,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./gettext-0.25.patch
-
-    # Fix the build with xcbuild’s inferior `PlistBuddy(8)`.
-    ./fix-with-xcbuild-plistbuddy.patch
   ];
 
   # use pregenerated nib files because generating them requires XCode
@@ -40,6 +37,8 @@ stdenv.mkDerivation rec {
     chmod -R u+w macosx/*.nib
     # pinentry_mac requires updated macros to correctly detect v2 API support in libassuan 3.x.
     cp '${lib.getDev libassuan}/share/aclocal/libassuan.m4' m4/libassuan.m4
+    substituteInPlace macosx/copyInfoPlist.sh \
+      --replace-fail "/usr/libexec/PlistBuddy" "PlistBuddy"
   '';
 
   strictDeps = true;
@@ -47,9 +46,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     makeBinaryWrapper
     texinfo
-
-    # for `PlistBuddy(8)`
-    xcbuild
+    re-plistbuddy
   ];
 
   configureFlags = [
