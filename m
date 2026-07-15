From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnat: remove old unused gnat patch
Date: Wed, 15 Jul 2026 20:32:42 +0000
Message-ID: <542352.patch.c0afb7f40da7@nixpkgs.nixlore.dev>
In-Reply-To: <542352@nixpkgs.nixlore.dev>
References: <542352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542352/commits/c0afb7f40da7cc28f6255981c6505e1a9d84d4e8
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnat-darwin-dylib-install-name-14.patch   | 21 -------------------
 1 file changed, 21 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch

diff --git a/pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch b/pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch
deleted file mode 100644
index 195f7b10c348..000000000000
--- a/pkgs/development/compilers/gcc/patches/14/gnat-darwin-dylib-install-name-14.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/gcc/ada/gcc-interface/Makefile.in b/gcc/ada/gcc-interface/Makefile.in
-index 0666fc00b..0e2d53eb8 100644
---- a/gcc/ada/gcc-interface/Makefile.in
-+++ b/gcc/ada/gcc-interface/Makefile.in
-@@ -793,14 +793,14 @@ gnatlib-shared-darwin:
- 		-o libgnat$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		$(GNATRTL_NONTASKING_OBJS) $(LIBGNAT_OBJS) \
- 		$(SO_OPTS) \
--		-Wl,-install_name,@rpath/libgnat$(hyphen)$(LIBRARY_VERSION)$(soext) \
-+		-Wl,-install_name,$(ADA_RTL_DSO_DIR)/libgnat$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		-nodefaultrpaths -Wl,-rpath,@loader_path/,-rpath,@loader_path/.. \
- 		-Wl,-rpath,@loader_path/../../../../ $(MISCLIB)
- 	cd $(RTSDIR); $(GCC_FOR_ADA_RTS) -dynamiclib $(PICFLAG_FOR_TARGET) \
- 		-o libgnarl$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		$(GNATRTL_TASKING_OBJS) \
- 		$(SO_OPTS) \
--		-Wl,-install_name,@rpath/libgnarl$(hyphen)$(LIBRARY_VERSION)$(soext) \
-+		-Wl,-install_name,$(ADA_RTL_DSO_DIR)/libgnarl$(hyphen)$(LIBRARY_VERSION)$(soext) \
- 		-nodefaultrpaths -Wl,-rpath,@loader_path/,-rpath,@loader_path/.. \
- 		-Wl,-rpath,@loader_path/../../../../ \
- 		$(THREADSLIB) -Wl,libgnat$(hyphen)$(LIBRARY_VERSION)$(soext)
