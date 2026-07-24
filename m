From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-screensaver: remove caribou
Date: Fri, 24 Jul 2026 04:01:27 +0000
Message-ID: <545113.patch.d0a46c514bd0@nixpkgs.nixlore.dev>
In-Reply-To: <545113@nixpkgs.nixlore.dev>
References: <545113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545113/commits/d0a46c514bd03bd4f4fec3ae27234f6c7173ec8e
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will disable virtual keyboard support for cinnamon-screensaver
(note that cinnamon-screensaver is only used when you explicitly
turn off `internal-screensaver-enabled`).
---
 pkgs/by-name/ci/cinnamon-screensaver/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index 797c93c8b77e..9db193173f14 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -11,7 +11,6 @@
   cinnamon-desktop,
   cinnamon,
   gtk3,
-  caribou,
   wrapGAppsHook3,
   gobject-introspection,
   python3,
@@ -75,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     cinnamon-desktop
     cinnamon
-    caribou
   ];
 
   postPatch = ''
@@ -86,13 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
       {} +
   '';
 
-  preFixup = ''
-    # https://github.com/NixOS/nixpkgs/issues/101881
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${caribou}/share"
-    )
-  '';
-
   postFixup = ''
     # Shared objects can't be wrapped.
     mv $out/libexec/cinnamon-screensaver/{.libcscreensaver.so-wrapped,libcscreensaver.so}
