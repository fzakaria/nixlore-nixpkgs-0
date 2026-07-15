From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zsync: 0.6.4 -> 0.6.6
Date: Wed, 15 Jul 2026 06:07:30 +0000
Message-ID: <542091.patch.e41c7398244f@nixpkgs.nixlore.dev>
In-Reply-To: <542091@nixpkgs.nixlore.dev>
References: <542091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542091/commits/e41c7398244fbc6355c67ca6f25efa00d60128a5
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsync/package.nix             | 21 ++++++++++---------
 .../zs/zsync/remove-inexisting-rsumtest.patch | 17 ---------------
 2 files changed, 11 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/zs/zsync/remove-inexisting-rsumtest.patch

diff --git a/pkgs/by-name/zs/zsync/package.nix b/pkgs/by-name/zs/zsync/package.nix
index 8661ab43b273..1f3e714f6329 100644
--- a/pkgs/by-name/zs/zsync/package.nix
+++ b/pkgs/by-name/zs/zsync/package.nix
@@ -3,26 +3,27 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  openssl,
   perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsync";
-  version = "0.6.4";
+  version = "0.6.6";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cph6";
     repo = "zsync";
-    tag = finalAttrs.version;
-    hash = "sha256-qZSjh23snJHWmrIUxRvpu5pZ1G3rJcnl08WGEEM+0Jw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HE9CwoFK6301rwwKY1zy+wvN1r6ODsecgClDGWKyB3s=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/c";
 
-  patches = [
-    ./remove-inexisting-rsumtest.patch
-    ./c23.patch
-  ];
+  patches = [ ./c23.patch ];
 
   makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
 
@@ -38,9 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ openssl ];
 
   doCheck = true;
 
@@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       ryand56
     ];
     platforms = with lib.platforms; all;
+    mainProgram = "zsync";
   };
 })
diff --git a/pkgs/by-name/zs/zsync/remove-inexisting-rsumtest.patch b/pkgs/by-name/zs/zsync/remove-inexisting-rsumtest.patch
deleted file mode 100644
index 2e16b58d1f8a..000000000000
--- a/pkgs/by-name/zs/zsync/remove-inexisting-rsumtest.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/c/librcksum/Makefile.am b/c/librcksum/Makefile.am
-index 0216e49..f4fce72 100644
---- a/librcksum/Makefile.am
-+++ b/librcksum/Makefile.am
-@@ -2,9 +2,8 @@
- 
- noinst_LIBRARIES = librcksum.a
- 
--TESTS = md4test rsumtest
--noinst_PROGRAMS = md4test rsumtest
-+TESTS = md4test
-+noinst_PROGRAMS = md4test
- 
- md4test_SOURCES = md4test.c md4.h md4.c
--rsumtest_SOURCES = rsum.c rsumtest.c hash.c range.c state.c md4.c ../progress.c
- librcksum_a_SOURCES = internal.h rcksum.h md4.h rsum.c hash.c state.c range.c md4.c
-
