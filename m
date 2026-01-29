From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: 2.11.1 -> 2.12.0
Date: Thu, 29 Jan 2026 13:51:57 +0000
Message-ID: <485051.patch.d1fd2eb69d69@nixpkgs.nixlore.dev>
In-Reply-To: <485051@nixpkgs.nixlore.dev>
References: <485051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485051/commits/d1fd2eb69d699d6828674f31bfef3486c3bbf569
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sssd/default.nix         | 17 +++++------------
 .../linux/sssd/fix-ldb-modules-path.patch       | 13 -------------
 2 files changed, 5 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch

diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index e90a485c6e79..0eba0aae426d 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  replaceVars,
   autoreconfHook,
   makeWrapper,
   glibc,
@@ -64,30 +63,23 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sssd";
-  version = "2.11.1";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "SSSD";
     repo = "sssd";
     tag = finalAttrs.version;
-    hash = "sha256-JN4GVx5rBfNBLaMpLcKgyd+CyNDafz85BXUcfg5kDXQ=";
+    hash = "sha256-9F+D7qZKwnP1U0zJbvzy0f7dQSKkfgJrewDJ4p+Svgk=";
   };
 
   patches = [
+    # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
     # Fix Kerberos Support version for PAC responder
-    ./fix-kerberos-version.patch
-
-    (replaceVars ./fix-ldb-modules-path.patch {
-      inherit ldb;
-      out = null; # will be replaced in postPatch https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384899857
-    })
+    #./fix-kerberos-version.patch
   ];
 
   postPatch = ''
     patchShebangs ./sbus_generate.sh.in
-
-    substituteInPlace src/confdb/confdb.c \
-      --replace-fail "@out@" "${placeholder "out"}"
   '';
 
   # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
@@ -116,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       --with-ldb-lib-dir=$out/modules/ldb
       --with-nscd=${glibc.bin}/sbin/nscd
       --with-sssd-user=root
+      --with-ldb-modules-path="${placeholder "out"}/modules/ldb:${ldb}/modules/ldb"
     )
   ''
   + lib.optionalString withSudo ''
diff --git a/pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch b/pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch
deleted file mode 100644
index 8324804a53e6..000000000000
--- a/pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/confdb/confdb.c b/src/confdb/confdb.c
-index 8c19142..7865684 100644
---- a/src/confdb/confdb.c
-+++ b/src/confdb/confdb.c
-@@ -775,6 +775,8 @@ int confdb_init(TALLOC_CTX *mem_ctx,
-     int ret = EOK;
-     mode_t old_umask;
- 
-+    setenv("LDB_MODULES_PATH", "@out@/modules/ldb:@ldb@/modules/ldb", 1);
-+
-     if (cdb_ctx == NULL) {
-         DEBUG(SSSDBG_FATAL_FAILURE, "Bad argument\n");
-         return EFAULT;
