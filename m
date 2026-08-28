From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovecot: 2.4.4 -> 2.4.5
Date: Fri, 28 Aug 2026 22:48:51 +0000
Message-ID: <557535.patch.8b6a7577cb68@nixpkgs.nixlore.dev>
In-Reply-To: <557535@nixpkgs.nixlore.dev>
References: <557535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557535/commits/8b6a7577cb68942cc99a8a95baaf68702f001a1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e00ab80292bb48173cf884876c878d005c9bb2ff)
---
 pkgs/by-name/do/dovecot/fix-lua-build.patch | 28 ---------------------
 pkgs/by-name/do/dovecot/package.nix         |  5 ++--
 2 files changed, 2 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/do/dovecot/fix-lua-build.patch

diff --git a/pkgs/by-name/do/dovecot/fix-lua-build.patch b/pkgs/by-name/do/dovecot/fix-lua-build.patch
deleted file mode 100644
index 23d2dcb9bcd3..000000000000
--- a/pkgs/by-name/do/dovecot/fix-lua-build.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/src/auth/Makefile.am b/src/auth/Makefile.am
-index 7474e76fb6..e7fc4aad0f 100644
---- a/src/auth/Makefile.am
-+++ b/src/auth/Makefile.am
-@@ -21,12 +21,11 @@ LUA_LIB =
- AUTH_LUA_LIBS =
- AUTH_LUA_LDADD =
- if HAVE_LUA
--
-+AUTH_LUA_LDADD += $(LUA_LIBS)
- if AUTH_LUA_PLUGIN
- LUA_LIB += libauthdb_lua.la
- else
- AUTH_LUA_LIBS += $(LIBDOVECOT_LUA)
--AUTH_LUA_LDADD += $(LUA_LIBS)
- endif
- endif
- 
-@@ -200,7 +199,7 @@ endif
- endif
- 
- if HAVE_LUA
--auth_libs += $(LIBDOVECOT_LUA) $(LUA_LIBS)
-+auth_libs += $(LIBDOVECOT_LUA)
- endif
- 
- if AUTH_LUA_PLUGIN
-
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index aae29eb5e8fd..f347a23e3573 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -1,9 +1,8 @@
 import ./generic.nix {
-  version = "2.4.4";
-  hash = "sha256-vy0R8TWQQ3BSOyTtWoa65CYgUfsJqkIU6QfnnzaqrI4=";
+  version = "2.4.5";
+  hash = "sha256-oZ9wmfsKSr54DB9NebRl+atuDrCL3johkskY6M1Hxmg=";
   patches = _: [
     # Fix loading extended modules.
     ./load-extended-modules.patch
-    ./fix-lua-build.patch
   ];
 }
