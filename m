From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.trajeR: remove obsolete patch
Date: Sat, 24 Oct 2026 22:14:00 +0000
Message-ID: <578538.patch.d6bb84a79a87@nixpkgs.nixlore.dev>
In-Reply-To: <578538@nixpkgs.nixlore.dev>
References: <578538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578538/commits/d6bb84a79a8734c75ea61b25c3660957165611f4
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix          |  4 ----
 pkgs/development/r-modules/patches/trajeR.patch | 13 -------------
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/development/r-modules/patches/trajeR.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7c2e770203a9..4484c7b649bd 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3085,10 +3085,6 @@ let
       ];
     });
 
-    trajeR = old.trajeR.overrideAttrs (attrs: {
-      patches = [ ./patches/trajeR.patch ];
-    });
-
     trigger = old.trigger.overrideAttrs (attrs: {
       postPatch = ''
         # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
diff --git a/pkgs/development/r-modules/patches/trajeR.patch b/pkgs/development/r-modules/patches/trajeR.patch
deleted file mode 100644
index 2424090567a9..000000000000
--- a/pkgs/development/r-modules/patches/trajeR.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/Makevars b/src/Makevars
-index d147226..a79380e 100755
---- a/src/Makevars
-+++ b/src/Makevars
-@@ -19,7 +19,7 @@ PKG_LIBS = $(SHLIB_OPENMP_CXXFLAGS) $(LAPACK_LIBS) $(BLAS_LIBS) $(FLIBS)
- 
- # strip debug symbols for smaller Linux binaries
- strippedLib: $(SHLIB)
--		if test -e "/usr/bin/strip" & test -e "/bin/uname" & [[ `uname` == "Linux" ]] ; \
-+		@if [[ -e "/usr/bin/strip" && -e "/bin/uname" && $(shell uname) == "Linux" ]] ; \
-         then /usr/bin/strip --strip-debug $(SHLIB); fi
- .phony: strippedLib
- 
