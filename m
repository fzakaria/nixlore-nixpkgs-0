From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpsl: remove gtk-doc dependency
Date: Thu, 28 May 2026 03:09:54 +0000
Message-ID: <525096.patch.09f8e2a8c8fb@nixpkgs.nixlore.dev>
In-Reply-To: <525096@nixpkgs.nixlore.dev>
References: <525096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525096/commits/09f8e2a8c8fbd24bec01e29e395cb4e20a0c6523
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't used, as doc generation has been disabled for 7 years.
---
 pkgs/by-name/li/libpsl/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
index 1a29128c1174..e4fad308040a 100644
--- a/pkgs/by-name/li/libpsl/package.nix
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -6,7 +6,6 @@
   autoreconfHook,
   docbook_xsl,
   docbook_xml_dtd_43,
-  gtk-doc,
   lzip,
   libidn2,
   libunistring,
@@ -44,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     docbook_xsl
     docbook_xml_dtd_43
-    gtk-doc
     lzip
     pkg-config
     libxslt
@@ -66,10 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/bin/psl-make-dafsa $out/share/man/man1/psl-make-dafsa*
   '';
 
-  preAutoreconf = ''
-    gtkdocize
-  '';
-
   configureFlags = [
     # "--enable-gtk-doc"
     "--enable-man"
