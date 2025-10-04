From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freefilesync: 14.4 -> 14.5
Date: Sat, 04 Oct 2025 09:23:32 +0000
Message-ID: <448482.patch.537a71a8a0c3@nixpkgs.nixlore.dev>
In-Reply-To: <448482@nixpkgs.nixlore.dev>
References: <448482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448482/commits/537a71a8a0c3570d42ce50a43f7bfafe49cb07ff
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/package.nix | 27 ++++++------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index c71d6aae4146..f9ec4d5035f0 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   replaceVars,
   fetchDebianPatch,
-  fetchFromGitHub,
   copyDesktopItems,
   pkg-config,
   wrapGAppsHook3,
@@ -15,43 +14,31 @@
   libidn2,
   libssh2,
   openssl,
-  wxGTK32,
+  wxwidgets_3_3,
   makeDesktopItem,
 }:
 
 let
-  wxwidgets_3_3 = wxGTK32.overrideAttrs (
+  wxwidgets_3_3' = wxwidgets_3_3.overrideAttrs (
     finalAttrs: previousAttrs: {
-      version = "3.3.0-unstable-2025-02-02";
-      src = fetchFromGitHub {
-        owner = "wxWidgets";
-        repo = "wxWidgets";
-        rev = "969c5a46b5c1da57836f721a4ce5df9feaa437f9";
-        fetchSubmodules = true;
-        hash = "sha256-ODPE896xc5RxdyfIzdPB5fsTeBm3O+asYJd99fuW6AY=";
-      };
       patches = [
         ./wxcolorhook.patch
       ];
-      configureFlags = lib.subtractLists [
-        "--disable-compat28"
-        "--enable-unicode"
-      ] previousAttrs.configureFlags;
     }
   );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freefilesync";
-  version = "14.4";
+  version = "14.5";
 
   src = fetchurl {
     url = "https://freefilesync.org/download/FreeFileSync_${finalAttrs.version}_Source.zip";
     # The URL only redirects to the file on the second attempt
     postFetch = ''
-      rm -f $out
-      tryDownload "$url"
+      rm -f "$out"
+      tryDownload "$url" "$out"
     '';
-    hash = "sha256-Jx/Q/RsCTy06kJfJeatqrEoTMz7wLZvPQ3bzFClvKWc=";
+    hash = "sha256-+qfj1zf3V5xxtvXgCa0QDDRhEPQ3Qzii5eKiMySuUUY=";
   };
 
   sourceRoot = ".";
@@ -87,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libidn2
     libssh2
     openssl
-    wxwidgets_3_3
+    wxwidgets_3_3'
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
