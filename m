From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxfs: drop
Date: Sun, 31 May 2026 20:36:24 +0000
Message-ID: <526495.patch.5e37564db506@nixpkgs.nixlore.dev>
In-Reply-To: <526495@nixpkgs.nixlore.dev>
References: <526495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526495/commits/5e37564db5068b3c9aec2cff01b5c25a2673dff3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on unsupported fuse2 and unmaintained upstream.
---
 .../bo/boxfs/libapp-include-ctype.diff        | 11 ---
 pkgs/by-name/bo/boxfs/package.nix             | 81 -------------------
 pkgs/by-name/bo/boxfs/use-stdbool.patch       | 18 -----
 .../bo/boxfs/work-around-API-borkage.patch    | 23 ------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 1 insertion(+), 133 deletions(-)
 delete mode 100644 pkgs/by-name/bo/boxfs/libapp-include-ctype.diff
 delete mode 100644 pkgs/by-name/bo/boxfs/package.nix
 delete mode 100644 pkgs/by-name/bo/boxfs/use-stdbool.patch
 delete mode 100644 pkgs/by-name/bo/boxfs/work-around-API-borkage.patch

diff --git a/pkgs/by-name/bo/boxfs/libapp-include-ctype.diff b/pkgs/by-name/bo/boxfs/libapp-include-ctype.diff
deleted file mode 100644
index ab0492165e86..000000000000
--- a/pkgs/by-name/bo/boxfs/libapp-include-ctype.diff
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/libapp/libapp/app.c b/libapp/libapp/app.c
-index 0188795..f9f1cfa 100644
---- a/libapp/libapp/app.c
-+++ b/libapp/libapp/app.c
-@@ -1,5 +1,6 @@
- #include "app.h"
- 
-+#include <ctype.h>
- #include <stdlib.h>
- #include <string.h>
- #include <libgen.h>
diff --git a/pkgs/by-name/bo/boxfs/package.nix b/pkgs/by-name/bo/boxfs/package.nix
deleted file mode 100644
index 2d9ca8313878..000000000000
--- a/pkgs/by-name/bo/boxfs/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  curl,
-  fuse,
-  libxml2,
-  pkg-config,
-}:
-
-let
-  srcs = {
-    boxfs2 = fetchFromGitHub {
-      sha256 = "10af1l3sjnh25shmq5gdnpyqk4vrq7i1zklv4csf1n2nrahln8j8";
-      rev = "d7018b0546d2dae956ae3da3fb95d2f63fa6d3ff";
-      repo = "boxfs2";
-      owner = "drotiro";
-    };
-    libapp = fetchFromGitHub {
-      sha256 = "1p2sbxiranan2n2xsfjkp3c6r2vcs57ds6qvjv4crs1yhxr7cp00";
-      rev = "febebe2bc0fb88d57bdf4eb4a2a54c9eeda3f3d8";
-      repo = "libapp";
-      owner = "drotiro";
-    };
-    libjson = fetchFromGitHub {
-      sha256 = "1vhss3gq44nl61fbnh1l3qzwvz623gwhfgykf1lf1p31rjr7273w";
-      rev = "75a7f50fca2c667bc5f32cdd6dd98f2b673f6657";
-      repo = "libjson";
-      owner = "vincenthz";
-    };
-  };
-in
-stdenv.mkDerivation {
-  pname = "boxfs";
-  version = "2-20150109";
-
-  src = srcs.boxfs2;
-
-  prePatch = with srcs; ''
-    substituteInPlace Makefile --replace "git pull" "true"
-    cp -a --no-preserve=mode ${libapp} libapp
-    cp -a --no-preserve=mode ${libjson} libjson
-  '';
-  patches = [
-    ./work-around-API-borkage.patch
-    ./libapp-include-ctype.diff
-    ./use-stdbool.patch
-  ];
-
-  buildInputs = [
-    curl
-    fuse
-    libxml2
-  ];
-  nativeBuildInputs = [ pkg-config ];
-
-  buildFlags = [
-    "static"
-    "CC=${stdenv.cc.targetPrefix}cc"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin "CFLAGS=-D_BSD_SOURCE";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install boxfs boxfs-init $out/bin
-  '';
-
-  meta = {
-    description = "FUSE file system for box.com accounts";
-    longDescription = ''
-      Store files on box.com (an account is required). The first time you run
-      boxfs, you will need to complete the authentication (oauth2) process and
-      grant access to your box.com account. Just follow the instructions on
-      the terminal and in your browser. When you've done using your files,
-      unmount the file system with `fusermount -u mountpoint`.
-    '';
-    homepage = "https://github.com/drotiro/boxfs2";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/bo/boxfs/use-stdbool.patch b/pkgs/by-name/bo/boxfs/use-stdbool.patch
deleted file mode 100644
index 9177886eadc3..000000000000
--- a/pkgs/by-name/bo/boxfs/use-stdbool.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/tmp/orig_base.h b/libapp/libapp/base.h
-index 7d8abdb..2f42b03 100644
---- a/tmp/orig_base.h
-+++ b/libapp/libapp/base.h
-@@ -1,12 +1,7 @@
- #ifndef APP_BASE_H
- #define APP_BASE_H
- 
--#ifndef __cplusplus
--typedef enum {
--        false = 0,
--        true = 1
--} bool;
--#endif
-+#include <stdbool.h>
- 
- #define ASSERT(clause) if( !clause) { fprintf(stderr, "Assertion '%s' failed at %s:%d\n", #clause, __FILE__, __LINE__ ); exit(-1); }
- 
diff --git a/pkgs/by-name/bo/boxfs/work-around-API-borkage.patch b/pkgs/by-name/bo/boxfs/work-around-API-borkage.patch
deleted file mode 100644
index a473111e7aa5..000000000000
--- a/pkgs/by-name/bo/boxfs/work-around-API-borkage.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/boxapi.c b/boxapi.c
-index 4964273..e4b7404 100644
---- a/boxapi.c
-+++ b/boxapi.c
-@@ -29,6 +29,7 @@
- #include <curl/curl.h>
- 
- #include <libxml/hash.h>
-+#include <libxml/parser.h>
- 
- #include <libapp/app.h>
- /* Building blocks for OpenBox api endpoints
-@@ -38,8 +39,8 @@
- //    AUTH
- #define API_KEY_VAL "f9ss11y2w0hg5r04jsidxlhk4pil28cf"
- #define API_SECRET  "r3ZHAIhsOL2FoHjgERI9xf74W5skIM0w"
--#define API_OAUTH_URL "https://app.box.com/api/oauth2/" //"https://www.box.com/api/oauth2/"
--#define API_OAUTH_AUTHORIZE API_OAUTH_URL "authorize?response_type=code&client_id=" API_KEY_VAL /*"&redirect_uri=http%3A//localhost"*/
-+#define API_OAUTH_URL "https://api.box.com/oauth2/" //"https://www.box.com/api/oauth2/"
-+#define API_OAUTH_AUTHORIZE "https://app.box.com/api/oauth2/authorize?response_type=code&client_id=" API_KEY_VAL /*"&redirect_uri=http%3A//localhost"*/
- #define API_OAUTH_TOKEN     API_OAUTH_URL "token"
- //    CALLS
- #define API_ENDPOINT	"https://api.box.com/2.0/"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6d6659140d42..088afc9a806b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -405,6 +405,7 @@ mapAliases {
   boost177 = throw "Boost 1.77 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
+  boxfs = throw "'boxfs' has been removed, as it depends on unsupported fuse2 and unmaintained upstream"; # Added 2026-05-30
   brasero-original = throw "'brasero-original' has been renamed to/replaced by 'brasero-unwrapped'"; # Converted to throw 2025-10-27
   breads-ad = throw "'breads-ad' has been removed because its source is no longer available"; # Added 2025-12-20
   break-time = throw "'break-time' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
