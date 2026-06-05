From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacs: drop stale dependency jansson
Date: Fri, 05 Jun 2026 14:36:34 +0000
Message-ID: <528448.patch.57b71d2781b2@nixpkgs.nixlore.dev>
In-Reply-To: <528448@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448/commits/57b71d2781b218ccd04680196b5878d4a0ce8780
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 30+ has native JSON support, and Emacs 29 was dropped from nixpkgs
some time ago.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 62c411aa1440..22246f9fe962 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -29,7 +29,6 @@
   gtk3-x11,
   harfbuzz,
   imagemagick,
-  jansson,
   libxaw,
   libxcursor,
   libxft,
@@ -80,8 +79,6 @@
   withGpm ? stdenv.hostPlatform.isLinux,
   # https://github.com/emacs-mirror/emacs/blob/emacs-27.2/etc/NEWS#L118-L120
   withImageMagick ? false,
-  # Emacs 30+ has native JSON support
-  withJansson ? lib.versionOlder version "30",
   withMailutils ? true,
   withMotif ? false,
   withNS ? stdenv.hostPlatform.isDarwin && !(variant == "macport" || noGui),
@@ -256,9 +253,6 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     (lib.getDev harfbuzz)
   ]
-  ++ lib.optionals withJansson [
-    jansson
-  ]
   ++ [
     libxml2
     ncurses
