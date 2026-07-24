From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] grayjay: unvendor and fix aarch64 build
Date: Fri, 24 Jul 2026 22:53:39 +0000
Message-ID: <545422.patch.76df39cd1c29@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/76df39cd1c29ce894ce01eecfdf75b56c078a160
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 6b97f23b7735..e24d2cb080d0 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -3,6 +3,10 @@
   fetchFromGitLab,
   dotnetCorePackages,
   lib,
+  ffmpeg,
+  curl-impersonateFull,
+  libsodium,
+  sqlite,
   libz,
   icu,
   openssl,
@@ -39,6 +43,7 @@
   wrapGAppsHook3,
   _experimental-update-script-combinators,
   grayjay-frontend,
+  grayjay-libcurlshim,
 }:
 let
   version = "17";
@@ -51,6 +56,9 @@ let
     fetchSubmodules = true;
     fetchLFS = true;
   };
+  getLibrary =
+    pkg: libnm:
+    "${lib.getLib pkg}/lib/lib${libnm}${pkg.drvAttrs.stdenv.hostPlatform.extensions.sharedLibrary}";
 in
 buildDotnetModule (finalAttrs: {
   pname = "grayjay";
@@ -71,6 +79,7 @@ buildDotnetModule (finalAttrs: {
     nss
     icu
     krb5
+    curl-impersonateFull
   ];
 
   nativeBuildInputs = [
@@ -126,11 +135,20 @@ buildDotnetModule (finalAttrs: {
   '';
 
   postInstall = ''
-    chmod +x $out/lib/grayjay/cef/dotcefnative
-    chmod +x $out/lib/grayjay/ffmpeg
-    rm $out/lib/grayjay/Portable
     ln -s /tmp/grayjay-launch $out/lib/grayjay/launch
     ln -s /tmp/grayjay-cef-launch $out/lib/grayjay/cef/launch
+
+    # Unvendor most stuff
+    rm -f $out/lib/grayjay/{Portable,ffmpeg,libcurl-impersonate.so,libcurlshim.so,libsodium.so,libe_sqlite3.so,FUTO.Updater.Client}
+    ln -s ${lib.getExe ffmpeg} $out/lib/grayjay/ffmpeg
+    ln -s ${getLibrary curl-impersonateFull "curl-impersonate"} $out/lib/grayjay/libcurl-impersonate.so
+    ln -s ${getLibrary grayjay-libcurlshim "curlshim"} $out/lib/grayjay/libcurlshim.so
+    ln -s ${getLibrary libsodium "sodium"} $out/lib/grayjay/libsodium.so
+    ln -s ${getLibrary sqlite "sqlite3"} $out/lib/grayjay/libe_sqlite3.so
+
+    # CEF is still vendored for now
+    chmod +x $out/lib/grayjay/cef/dotcefnative
+
     mkdir -p $out/share/icons/hicolor/scalable/apps
     ln -s $out/lib/grayjay/grayjay.png $out/share/icons/hicolor/scalable/apps/grayjay.png
   '';
@@ -195,7 +213,10 @@ buildDotnetModule (finalAttrs: {
       samfundev
       pandapip1
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     mainProgram = "Grayjay";
   };
 })
