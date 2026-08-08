From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-smalltalk: remove gtk2 support
Date: Sat, 08 Aug 2026 18:16:27 +0000
Message-ID: <550547.patch.f6631d22bb84@nixpkgs.nixlore.dev>
In-Reply-To: <550547@nixpkgs.nixlore.dev>
References: <550547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550547/commits/f6631d22bb84429a31bca2d9ebf3958c764692b4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Means the gtk2 `gst-browser` feature of this package will not be
available, but at least keeps it available for users who do not depend
on that. May be a candidate for dropping in the future.

Part of https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/gn/gnu-smalltalk/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-smalltalk/package.nix b/pkgs/by-name/gn/gnu-smalltalk/package.nix
index 87811a8543a0..928924f1c16c 100644
--- a/pkgs/by-name/gn/gnu-smalltalk/package.nix
+++ b/pkgs/by-name/gn/gnu-smalltalk/package.nix
@@ -11,7 +11,6 @@
   readline,
   gmp,
   gnutls,
-  gtk2,
   cairo,
   SDL,
   sqlite,
@@ -63,14 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     gmp
     gnutls
-    gtk2
     cairo
     SDL
     sqlite
   ]
   ++ lib.optional emacsSupport emacs;
 
-  configureFlags = lib.optional (!emacsSupport) "--without-emacs";
+  configureFlags = [ "--enable-gtk=no" ] ++ lib.optionals (!emacsSupport) [ "--without-emacs" ];
 
   hardeningDisable = [ "format" ];
 
