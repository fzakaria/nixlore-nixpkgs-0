From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] rPackages.trajeR: fix build
Date: Thu, 19 Feb 2026 22:53:37 +0000
Message-ID: <492288.patch.be4de6bbc87d@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/be4de6bbc87d7b61474030e77a11a0c8e4d20e11
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix          |  4 ++++
 pkgs/development/r-modules/patches/trajeR.patch | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/r-modules/patches/trajeR.patch

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f0152970898e..9d361ac16168 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1870,6 +1870,10 @@ let
       ];
     });
 
+    trajeR = old.trajeR.overrideAttrs (attrs: {
+      patches = [ ./patches/trajeR.patch ];
+    });
+
     arcpbf = old.arcpbf.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
diff --git a/pkgs/development/r-modules/patches/trajeR.patch b/pkgs/development/r-modules/patches/trajeR.patch
new file mode 100644
index 000000000000..2424090567a9
--- /dev/null
+++ b/pkgs/development/r-modules/patches/trajeR.patch
@@ -0,0 +1,13 @@
+diff --git a/src/Makevars b/src/Makevars
+index d147226..a79380e 100755
+--- a/src/Makevars
++++ b/src/Makevars
+@@ -19,7 +19,7 @@ PKG_LIBS = $(SHLIB_OPENMP_CXXFLAGS) $(LAPACK_LIBS) $(BLAS_LIBS) $(FLIBS)
+ 
+ # strip debug symbols for smaller Linux binaries
+ strippedLib: $(SHLIB)
+-		if test -e "/usr/bin/strip" & test -e "/bin/uname" & [[ `uname` == "Linux" ]] ; \
++		@if [[ -e "/usr/bin/strip" && -e "/bin/uname" && $(shell uname) == "Linux" ]] ; \
+         then /usr/bin/strip --strip-debug $(SHLIB); fi
+ .phony: strippedLib
+ 
