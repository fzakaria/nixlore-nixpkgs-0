From: "Elliot Cameron" <camerone@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: drop graphviz from buildInputs
Date: Fri, 13 Nov 2026 21:48:39 +0000
Message-ID: <587858.patch.015d0a37b442@nixpkgs.nixlore.dev>
In-Reply-To: <587858@nixpkgs.nixlore.dev>
References: <587858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587858/commits/015d0a37b44258a3ca99e4dab27ea1e598407bcf
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graphviz has been an input since the expression was added (3.0.1, 2013),
but nothing in R's build uses it: configure, the Makefiles and the manuals
never look for it, and R packages that want it bring their own (Rgraphviz
bundles graphviz; Rsymphony lists it in r-modules).

Being a build input, its directories reach the compiler's and
pkg-config's search paths, which R records as text: etc/Makeconf's
"# configure ..." line and bin/libtool's sys_lib_search_path,
compiler_lib_search_path and postdeps. Those references keep graphviz and
its closure (glib, cairo, pango, gd, ...) in R's runtime closure for
nothing.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/r/R/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index 7310f114d555..c4c74fc34e9b 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -22,7 +22,6 @@
   zlib,
   less,
   texinfo,
-  graphviz,
   icu,
   pkg-config,
   bison,
@@ -98,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     less
     texinfo
-    graphviz
     icu
     which
     blas
