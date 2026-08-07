From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightdm: Drop gettext patch
Date: Fri, 07 Aug 2026 10:56:48 +0000
Message-ID: <550143.patch.73e128f7e4ab@nixpkgs.nixlore.dev>
In-Reply-To: <550143@nixpkgs.nixlore.dev>
References: <550143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550143/commits/73e128f7e4ab7c0e2c552b4ca6a6d6605fc31b40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds without the patch, from https://savannah.gnu.org/news/?id=10789
there is "autopoint no longer fails if configure.ac contains no AM_GNU_GETTEXT_VERSION".
---
 pkgs/by-name/li/lightdm/package.nix               |  3 ---
 pkgs/by-name/li/lightdm/use-regular-gettext.patch | 13 -------------
 2 files changed, 16 deletions(-)
 delete mode 100644 pkgs/by-name/li/lightdm/use-regular-gettext.patch

diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index 0bc4f2733e6a..4dec7936bfdc 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -94,9 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./fix-paths.patch {
       plymouth = "${plymouth}/bin/plymouth";
     })
-
-    # glib gettext is deprecated and broken, so use regular gettext instead
-    ./use-regular-gettext.patch
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/by-name/li/lightdm/use-regular-gettext.patch b/pkgs/by-name/li/lightdm/use-regular-gettext.patch
deleted file mode 100644
index 78efed8bf8de..000000000000
--- a/pkgs/by-name/li/lightdm/use-regular-gettext.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 6f2e706f..6307dd59 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -195,6 +195,8 @@ dnl Internationalization
- dnl ###########################################################################
- 
- IT_PROG_INTLTOOL(0.35.0)
-+AM_GNU_GETTEXT([external])
-+AM_GNU_GETTEXT_VERSION([0.21])
- AC_SUBST(GETTEXT_PACKAGE, lightdm)
- AC_DEFINE_UNQUOTED(GETTEXT_PACKAGE, "$GETTEXT_PACKAGE", Gettext package)
- 
