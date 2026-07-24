From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xhtml1: drop
Date: Fri, 24 Jul 2026 10:21:34 +0000
Message-ID: <545189.patch.921182a0763e@nixpkgs.nixlore.dev>
In-Reply-To: <545189@nixpkgs.nixlore.dev>
References: <545189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545189/commits/921182a0763e3e1f36918a351bc844a11f174294
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xhtml1/package.nix | 38 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/xh/xhtml1/package.nix

diff --git a/pkgs/by-name/xh/xhtml1/package.nix b/pkgs/by-name/xh/xhtml1/package.nix
deleted file mode 100644
index 020abcab5419..000000000000
--- a/pkgs/by-name/xh/xhtml1/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  libxml2,
-}:
-
-stdenv.mkDerivation {
-  pname = "xhtml1";
-  version = "0-unstable-2002-08-01";
-
-  src = fetchzip {
-    url = "https://www.w3.org/TR/xhtml1/xhtml1.tgz";
-    hash = "sha256-Y/IZqFAPjRl5ol5hekCEmv6l4LEP0HUIuyxU/SPfC28=";
-  };
-
-  nativeBuildInputs = [ libxml2 ];
-
-  installPhase = ''
-    mkdir -p $out/xml/dtd/xhtml1
-    cp DTD/*.ent DTD/*.dtd $out/xml/dtd/xhtml1
-
-    # Generate an XML catalog.
-    cat=$out/xml/dtd/xhtml1/catalog.xml
-    xmlcatalog --noout --create $cat
-    grep PUBLIC DTD/*.soc | while read x; do
-        eval a=($x)
-        xmlcatalog --noout --add public "''${a[1]}" "''${a[2]}" $cat
-    done
-  '';
-
-  meta = {
-    homepage = "https://www.w3.org/TR/xhtml1/";
-    description = "DTDs for XHTML 1.0, the Extensible HyperText Markup Language";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.w3c-19980720;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d55f467d73f..c8aff5195f44 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2532,6 +2532,7 @@ mapAliases {
   xf86videowsfb = throw "The Xorg BSD wsdisplay framebuffer video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
   xflux = throw "'xflux' has been removed as it was unmaintained"; # Added 2025-08-22
   xflux-gui = throw "'xflux-gui' has been removed as it was unmaintained"; # Added 2025-08-22
+  xhtml1 = throw "'xhtml1' has been removed because it was superseded in 2018"; # Added 2026-07-24
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
   xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
   xkeyboardconfig = xkeyboard-config; # Added 2026-02-04
