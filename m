From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: fix tests issues
Date: Sat, 27 Sep 2025 09:19:06 +0000
Message-ID: <446589.patch.979a95c40a46@nixpkgs.nixlore.dev>
In-Reply-To: <446589@nixpkgs.nixlore.dev>
References: <446589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446589/commits/979a95c40a46be30589499e8871d5a7c8c0029e0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sssd.nix                |  1 -
 pkgs/os-specific/linux/sssd/default.nix             | 12 ++++++++++++
 .../linux/sssd/fix-ldb-modules-path.patch           | 13 +++++++++++++
 3 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 284b2972d300..11374f9c014d 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -21,7 +21,6 @@ in
         description = "Contents of {file}`sssd.conf`.";
         default = ''
           [sssd]
-          config_file_version = 2
           services = nss, pam
           domains = shadowutils
 
diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
index 04118ecc168f..1072c9aa148f 100644
--- a/pkgs/os-specific/linux/sssd/default.nix
+++ b/pkgs/os-specific/linux/sssd/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  replaceVars,
   autoreconfHook,
   makeWrapper,
   glibc,
@@ -72,8 +73,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JN4GVx5rBfNBLaMpLcKgyd+CyNDafz85BXUcfg5kDXQ=";
   };
 
+  patches = [
+    (replaceVars ./fix-ldb-modules-path.patch {
+      inherit ldb;
+      out = null; # will be replaced in postPatch https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384899857
+    })
+  ];
+
   postPatch = ''
     patchShebangs ./sbus_generate.sh.in
+
+    substituteInPlace src/confdb/confdb.c \
+      --replace-fail "@out@" "${placeholder "out"}"
   '';
 
   # Something is looking for <libxml/foo.h> instead of <libxml2/libxml/foo.h>
@@ -101,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
       --with-xml-catalog-path=''${SGML_CATALOG_FILES%%:*}
       --with-ldb-lib-dir=$out/modules/ldb
       --with-nscd=${glibc.bin}/sbin/nscd
+      --with-sssd-user=root
     )
   ''
   + lib.optionalString withSudo ''
diff --git a/pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch b/pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch
new file mode 100644
index 000000000000..8324804a53e6
--- /dev/null
+++ b/pkgs/os-specific/linux/sssd/fix-ldb-modules-path.patch
@@ -0,0 +1,13 @@
+diff --git a/src/confdb/confdb.c b/src/confdb/confdb.c
+index 8c19142..7865684 100644
+--- a/src/confdb/confdb.c
++++ b/src/confdb/confdb.c
+@@ -775,6 +775,8 @@ int confdb_init(TALLOC_CTX *mem_ctx,
+     int ret = EOK;
+     mode_t old_umask;
+ 
++    setenv("LDB_MODULES_PATH", "@out@/modules/ldb:@ldb@/modules/ldb", 1);
++
+     if (cdb_ctx == NULL) {
+         DEBUG(SSSDBG_FATAL_FAILURE, "Bad argument\n");
+         return EFAULT;
