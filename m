From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxrandr: force-enable gtk3
Date: Wed, 12 Aug 2026 02:19:11 +0000
Message-ID: <551717.patch.931b99d8e92d@nixpkgs.nixlore.dev>
In-Reply-To: <551717@nixpkgs.nixlore.dev>
References: <551717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551717/commits/931b99d8e92dcbefc82db5570a0624a12851b301
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting rid of GTK2, so we force on GTK3 support.
---
 pkgs/by-name/lx/lxrandr/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lx/lxrandr/package.nix b/pkgs/by-name/lx/lxrandr/package.nix
index 70a386945c48..86b067c4acb4 100644
--- a/pkgs/by-name/lx/lxrandr/package.nix
+++ b/pkgs/by-name/lx/lxrandr/package.nix
@@ -4,10 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   intltool,
-  gtk2,
   libx11,
   xrandr,
-  withGtk3 ? false,
   gtk3,
   autoreconfHook,
   libxslt,
@@ -29,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--enable-man"
-  ]
-  ++ lib.optional withGtk3 "--enable-gtk3";
+    "--enable-gtk3"
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -47,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     xrandr
-    (if withGtk3 then gtk3 else gtk2)
+    gtk3
   ];
 
   meta = {
