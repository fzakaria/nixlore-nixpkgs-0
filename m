From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: replace patch
Date: Sat, 17 Oct 2026 21:59:59 +0000
Message-ID: <575417.patch.fb0bb9539c25@nixpkgs.nixlore.dev>
In-Reply-To: <575417@nixpkgs.nixlore.dev>
References: <575417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575417/commits/fb0bb9539c253cdfad99bf41d34eb0b0fdb90398
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace our bespoke patch for upstream issue
https://github.com/weechat/weechat/issues/2031 with the new upstream
patch. This ensures that the patch gets removed the next time weechat is
updated, and it might also fix other issues.
---
 pkgs/applications/networking/irc/weechat/default.nix | 11 ++++++++---
 .../networking/irc/weechat/gettext-intl.patch        | 12 ------------
 2 files changed, 8 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/weechat/gettext-intl.patch

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index e529cdd43919..8a33fe48f5e4 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchurl,
+  fetchpatch,
   lib,
   ncurses,
   openssl,
@@ -112,9 +113,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-uHRMb13FVDBieR9WPgUW28lqNhYeGgPEaLO33Mi+Wv8=";
   };
 
-  # Why is this needed? https://github.com/weechat/weechat/issues/2031
-  patches = lib.optionals gettext.gettextNeedsLdflags [
-    ./gettext-intl.patch
+  patches = [
+    # https://github.com/weechat/weechat/issues/2031
+    (fetchpatch {
+      url = "https://github.com/weechat/weechat/commit/b457688b41e429372a3dac64efd2534fdf4b2f73.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-3UBsAsAVWDnaQ9RSxJkg8+MYTXyoM4l46b56BW7wzuY=";
+    })
   ];
 
   outputs = [
diff --git a/pkgs/applications/networking/irc/weechat/gettext-intl.patch b/pkgs/applications/networking/irc/weechat/gettext-intl.patch
deleted file mode 100644
index 7b95472c06fa..000000000000
--- a/pkgs/applications/networking/irc/weechat/gettext-intl.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/cmake/FindGettext.cmake b/cmake/FindGettext.cmake
-index 358734688..ffcbf7ef4 100644
---- a/cmake/FindGettext.cmake
-+++ b/cmake/FindGettext.cmake
-@@ -42,6 +42,7 @@ find_path(LIBINTL_INCLUDE
- )
- 
- set(CMAKE_REQUIRED_INCLUDES ${LIBINTL_INCLUDE})
-+set(CMAKE_REQUIRED_FLAGS "-lintl")
- 
- check_include_files(libintl.h HAVE_LIBINTL_H)
- 
