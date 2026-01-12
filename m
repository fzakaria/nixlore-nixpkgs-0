From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.18.0 -> 4.19.0
Date: Mon, 12 Jan 2026 02:40:03 +0000
Message-ID: <479217.patch.1d412dc85cbe@nixpkgs.nixlore.dev>
In-Reply-To: <479217@nixpkgs.nixlore.dev>
References: <479217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479217/commits/1d412dc85cbefcd8af5c4210c843ec1d0258b89b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shadow-maint/shadow/compare/4.18.0...4.19.0
---
 pkgs/by-name/sh/shadow/disable-xaprintf-test.patch | 14 --------------
 pkgs/by-name/sh/shadow/package.nix                 |  8 +++-----
 2 files changed, 3 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shadow/disable-xaprintf-test.patch

diff --git a/pkgs/by-name/sh/shadow/disable-xaprintf-test.patch b/pkgs/by-name/sh/shadow/disable-xaprintf-test.patch
deleted file mode 100644
index bdf45af1d604..000000000000
--- a/pkgs/by-name/sh/shadow/disable-xaprintf-test.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/tests/unit/Makefile.am b/tests/unit/Makefile.am
-index 6e94318..dca18bb 100644
---- a/tests/unit/Makefile.am
-+++ b/tests/unit/Makefile.am
-@@ -10,8 +10,7 @@ check_PROGRAMS = \
-     test_snprintf \
-     test_strncpy \
-     test_strtcpy \
--    test_typetraits \
--    test_xaprintf
-+    test_typetraits
- 
- if ENABLE_LOGIND
- check_PROGRAMS += \
diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 24a2f1fc11e5..40d3b1c342b2 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadow";
-  version = "4.18.0";
+  version = "4.19.0";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = "shadow";
     tag = finalAttrs.version;
-    hash = "sha256-M7We3JboNpr9H0ELbKcFtMvfmmVYaX9dYcsQ3sVX0lM=";
+    hash = "sha256-c9VsFPdByLwhQoYt2oYiFOKiP0YF3OYRIEdOWAAJKrk=";
   };
 
   outputs = [
@@ -77,9 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Would have to be done as part of the NixOS modules,
     # see https://github.com/NixOS/nixpkgs/issues/109457
     ./fix-install-with-tcb.patch
-    # This unit test fails: https://github.com/shadow-maint/shadow/issues/1382
-    # Can be removed after the next release
-    ./disable-xaprintf-test.patch
   ];
 
   postPatch = ''
@@ -103,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-group-name-max-length=32"
     "--with-bcrypt"
     "--with-yescrypt"
+    "--disable-logind" # needs systemd, which causes infinite recursion
     (lib.withFeature withLibbsd "libbsd")
   ]
   ++ lib.optional (stdenv.hostPlatform.libc != "glibc") "--disable-nscd"
