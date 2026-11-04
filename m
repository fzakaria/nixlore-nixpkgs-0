From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia: fix libgmpxx install names on darwin
Date: Wed, 04 Nov 2026 08:54:19 +0000
Message-ID: <583108.patch.6e1d44bf951a@nixpkgs.nixlore.dev>
In-Reply-To: <583108@nixpkgs.nixlore.dev>
References: <583108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583108/commits/6e1d44bf951a31c66ce0a800c46112702e45fa3c
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Opus 5.5
---
 pkgs/development/compilers/julia/default.nix  |  1 +
 .../patches/1.12/0003-gmp-install-names.patch | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/compilers/julia/patches/1.12/0003-gmp-install-names.patch

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 8f1ea7d741cc..78b722a1cb03 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -126,6 +126,7 @@ in
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
           ./patches/1.12/0001-zlib-rpath.patch
           ./patches/1.12/0002-lbt-blas-detection.patch
+          ./patches/1.12/0003-gmp-install-names.patch
         ];
       })
       (
diff --git a/pkgs/development/compilers/julia/patches/1.12/0003-gmp-install-names.patch b/pkgs/development/compilers/julia/patches/1.12/0003-gmp-install-names.patch
new file mode 100644
index 000000000000..f68648fff12a
--- /dev/null
+++ b/pkgs/development/compilers/julia/patches/1.12/0003-gmp-install-names.patch
@@ -0,0 +1,23 @@
+Subject: [PATCH] fix libgmpxx install names on darwin
+
+deps/gmp.mk only ran INSTALL_NAME_CMD on libgmp, so libgmpxx kept the
+absolute build-directory paths it was linked with, both as its own id and
+as its reference to libgmp. Loading GMP_jll from an installed tree then
+fails with "Library not loaded: <builddir>/usr/lib/libgmp.10.dylib".
+
+diff --git a/deps/gmp.mk b/deps/gmp.mk
+index 23075c8..4410182 100644
+--- a/deps/gmp.mk
++++ b/deps/gmp.mk
+@@ -68,7 +68,10 @@ $(eval $(call staged-install, \
+ 	gmp,gmp-$(GMP_VER), \
+ 	MAKE_INSTALL,,, \
+ 	$$(WIN_MAKE_HARD_LINK) $(build_bindir)/libgmp-*.dll $(build_bindir)/libgmp.dll && \
+-		$$(INSTALL_NAME_CMD)libgmp.$$(SHLIB_EXT) $$(build_shlibdir)/libgmp.$$(SHLIB_EXT)))
++		$$(INSTALL_NAME_CMD)libgmp.$$(SHLIB_EXT) $$(build_shlibdir)/libgmp.$$(SHLIB_EXT) && \
++		$$(INSTALL_NAME_CMD)libgmpxx.$$(SHLIB_EXT) $$(build_shlibdir)/libgmpxx.$$(SHLIB_EXT) && \
++		$$(INSTALL_NAME_CHANGE_CMD) $$(build_shlibdir)/libgmp.10.dylib @rpath/libgmp.$$(SHLIB_EXT) \
++			$$(build_shlibdir)/libgmpxx.$$(SHLIB_EXT)))
+ 
+ clean-gmp:
+ 	-rm -f $(BUILDDIR)/gmp-$(GMP_VER)/build-configured $(BUILDDIR)/gmp-$(GMP_VER)/build-compiled
