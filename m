From: "ui-1" <134524800+ui-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] curl-impersonateFull: drop
Date: Tue, 18 Aug 2026 20:16:54 +0000
Message-ID: <554045.patch.8c246486a0a1@nixpkgs.nixlore.dev>
In-Reply-To: <554045@nixpkgs.nixlore.dev>
References: <554045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554045/commits/8c246486a0a1d43b3fdec275d161a15634188f94
X-GitHub-Login: ui-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curl-impersonateFull/package.nix | 9 ---------
 pkgs/by-name/gr/grayjay-libcurlshim/package.nix  | 8 ++++----
 pkgs/by-name/gr/grayjay/package.nix              | 6 +++---
 pkgs/top-level/aliases.nix                       | 1 +
 4 files changed, 8 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/cu/curl-impersonateFull/package.nix

diff --git a/pkgs/by-name/cu/curl-impersonateFull/package.nix b/pkgs/by-name/cu/curl-impersonateFull/package.nix
deleted file mode 100644
index 57c943a5635d..000000000000
--- a/pkgs/by-name/cu/curl-impersonateFull/package.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ lib, curl-impersonate }:
-
-# nixpkgs-update: no auto update
-curl-impersonate.override {
-  c-aresSupport = true;
-}
-// {
-  meta = lib.removeAttrs (curl-impersonate.meta or { }) [ "position" ];
-}
diff --git a/pkgs/by-name/gr/grayjay-libcurlshim/package.nix b/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
index b25045f21772..63fc9bc58569 100644
--- a/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
+++ b/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   grayjay,
-  curl-impersonateFull,
+  curl-impersonate,
 }:
 
 stdenv.mkDerivation {
@@ -18,15 +18,15 @@ stdenv.mkDerivation {
   __structuredAttrs = true;
   strictDeps = true;
   separateDebugInfo = true;
-  buildInputs = [ curl-impersonateFull ];
+  buildInputs = [ curl-impersonate ];
   buildPhase = ''
     runHook preBuild
 
     $CC -shared -fPIC \
-      -I ${lib.getDev curl-impersonateFull}/include \
+      -I ${lib.getDev curl-impersonate}/include \
       "curlshim.c" \
       -o libcurlshim.so \
-      -L ${lib.getLib curl-impersonateFull}/lib -lcurl-impersonate
+      -L ${lib.getLib curl-impersonate}/lib -lcurl-impersonate
 
     runHook postBuild
   '';
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index e7b2a8be22d4..b769e9feb836 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -4,7 +4,7 @@
   dotnetCorePackages,
   lib,
   ffmpeg,
-  curl-impersonateFull,
+  curl-impersonate,
   libsodium,
   sqlite,
   libz,
@@ -81,7 +81,7 @@ buildDotnetModule (finalAttrs: {
     nss
     icu
     krb5
-    curl-impersonateFull
+    curl-impersonate
   ];
 
   nativeBuildInputs = [
@@ -143,7 +143,7 @@ buildDotnetModule (finalAttrs: {
     # Unvendor most stuff
     rm -f $out/lib/grayjay/{Portable,ffmpeg,libcurl-impersonate.so,libcurlshim.so,libsodium.so,libe_sqlite3.so,FUTO.Updater.Client}
     ln -s ${lib.getExe ffmpeg} $out/lib/grayjay/ffmpeg
-    ln -s ${getLibrary curl-impersonateFull "curl-impersonate"} $out/lib/grayjay/libcurl-impersonate.so
+    ln -s ${getLibrary curl-impersonate "curl-impersonate"} $out/lib/grayjay/libcurl-impersonate.so
     ln -s ${getLibrary grayjay-libcurlshim "curlshim"} $out/lib/grayjay/libcurlshim.so
     ln -s ${getLibrary libsodium "sodium"} $out/lib/grayjay/libsodium.so
     ln -s ${getLibrary sqlite "sqlite3"} $out/lib/grayjay/libe_sqlite3.so
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09db28ca2503..8fc80b2747a4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -653,6 +653,7 @@ mapAliases {
   curaPlugins = throw "'curaPlugins' has been removed, as it was unmaintained in nixpkgs"; # Added 2026-05-22
   curl-impersonate-chrome = warnAlias "curl-impersonate-chrome has been renamed to curl-impersonate" curl-impersonate; # Added 2025-11-02
   curl-impersonate-ff = throw "curl-impersonate-ff has been removed because it is unmaintained upstream and has vulnerable dependencies. Use curl-impersonate instead."; # Added 2025-11-02
+  curl-impersonateFull = throw "curl-impersonateFull has been removed because c-ares (only thing differentiating it from curl-impersonate) was removed upstream. Use curl-impersonate instead."; # Added 2026-08-18
   curlftpfs = throw "'curlftpfs' has been removed due to lack of fuse 3 support."; # Added 2026-06-05
   curlHTTP3 = warnAlias "'curlHTTP3' has been removed, as 'curl' now has HTTP/3 support enabled by default" curl; # Added 2025-08-22
   cvemap = vulnx; # Added 2026-04-19
