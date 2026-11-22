From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdesktop: drop
Date: Sun, 22 Nov 2026 22:43:25 +0000
Message-ID: <591889.patch.a8b2bea671f8@nixpkgs.nixlore.dev>
In-Reply-To: <591889@nixpkgs.nixlore.dev>
References: <591889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591889/commits/a8b2bea671f8fc8f3e2df2006480a552106a38ee
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdesktop/package.nix          | 71 -------------------
 .../rd/rdesktop/rdesktop-configure-c99.patch  | 24 -------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 95 deletions(-)
 delete mode 100644 pkgs/by-name/rd/rdesktop/package.nix
 delete mode 100644 pkgs/by-name/rd/rdesktop/rdesktop-configure-c99.patch

diff --git a/pkgs/by-name/rd/rdesktop/package.nix b/pkgs/by-name/rd/rdesktop/package.nix
deleted file mode 100644
index c50c8da55514..000000000000
--- a/pkgs/by-name/rd/rdesktop/package.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openssl,
-  libx11,
-  krb5,
-  libxcursor,
-  libtasn1,
-  nettle,
-  gnutls,
-  pkg-config,
-  autoreconfHook,
-  libiconv,
-  fetchpatch,
-  enableCredssp ? (!stdenv.hostPlatform.isDarwin),
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rdesktop";
-  version = "1.9.0";
-
-  src = fetchFromGitHub {
-    owner = "rdesktop";
-    repo = "rdesktop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6Kx3giHMDc+5XfPCtjJ3NysCmTnb0TGrR8Mj0bgM0+g=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-  buildInputs = [
-    openssl
-    libx11
-    libxcursor
-    libtasn1
-    nettle
-    gnutls
-  ]
-  ++ lib.optional enableCredssp krb5
-  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
-
-  configureFlags = [
-    "--with-ipv6"
-    "--with-openssl=${openssl.dev}"
-    "--disable-smartcard"
-  ]
-  ++ lib.optional (!enableCredssp) "--disable-credssp";
-
-  patches = [
-    ./rdesktop-configure-c99.patch
-    (fetchpatch {
-      url = "https://github.com/rdesktop/rdesktop/commit/105c8cb69facf26238cd48f14ca9dbc0ff6be6bd.patch";
-      hash = "sha256-3/y7JaKDyULhlzwP3bsA8kOq7g4AvWUi50gxkCZ8sbU=";
-    })
-    (fetchpatch {
-      url = "https://github.com/rdesktop/rdesktop/commit/53ba87dc174175e98332e22355ad8662c02880d6.patch";
-      hash = "sha256-ORGHdabSu9kVkNovweqFVS53dx6NbiryPlgi6Qp83BA=";
-    })
-  ];
-
-  meta = {
-    description = "Open source client for Windows Terminal Services";
-    mainProgram = "rdesktop";
-    homepage = "http://www.rdesktop.org/";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.gpl2;
-  };
-})
diff --git a/pkgs/by-name/rd/rdesktop/rdesktop-configure-c99.patch b/pkgs/by-name/rd/rdesktop/rdesktop-configure-c99.patch
deleted file mode 100644
index 4962569166a7..000000000000
--- a/pkgs/by-name/rd/rdesktop/rdesktop-configure-c99.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Avoid spurious implicit int/implicit function declaration errors in the
-statvfs64 check (which still fails on Fedora; statvfs is used instead).
-
-Submitted upstream: <https://github.com/rdesktop/rdesktop/pull/407>
-
-diff --git a/configure.ac b/configure.ac
-index 1ab12a83b01f8a47..b5092b0f8cab520f 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -668,12 +668,13 @@ if test $space = no; then
-   # SVR4
-   AC_CACHE_CHECK([statvfs64 function (SVR4)], fu_cv_sys_stat_statvfs64,
-   [AC_TRY_RUN([
-+#include <stdlib.h>
- #if defined(HAVE_UNISTD_H)
- #include <unistd.h>
- #endif
- #include <sys/types.h>
- #include <sys/statvfs.h>
--  main ()
-+  int main (void)
-   {
-     struct statvfs64 fsd;
-     exit (statvfs64 (".", &fsd));
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 91a556381151..3b2f2362dde4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2394,6 +2394,7 @@ mapAliases {
   rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
   rates = throw "'rates' has been removed as it was broken and unmaintained upstream"; # Added 2026-08-24
   raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
+  rdesktop = throw "'rdesktop' has been removed due to a lack of maintenance upstream"; # Added 2026-11-22
   react-native-debugger = throw "'react-native-debugger' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-02
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
   recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
