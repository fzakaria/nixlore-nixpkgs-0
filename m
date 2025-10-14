From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s3backer: 2.1.4 -> 2.1.6
Date: Tue, 14 Oct 2025 03:33:06 +0000
Message-ID: <451847.patch.4869c07d0fd6@nixpkgs.nixlore.dev>
In-Reply-To: <451847@nixpkgs.nixlore.dev>
References: <451847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451847/commits/4869c07d0fd601c5b9f0997f560f682e68d6714d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/archiecobbs/s3backer/compare/2.1.4...2.1.6
---
 .../s3/s3backer/fix-darwin-builds.patch       | 25 -----------------
 pkgs/by-name/s3/s3backer/package.nix          | 28 ++++++++-----------
 2 files changed, 11 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/s3/s3backer/fix-darwin-builds.patch

diff --git a/pkgs/by-name/s3/s3backer/fix-darwin-builds.patch b/pkgs/by-name/s3/s3backer/fix-darwin-builds.patch
deleted file mode 100644
index e5755f1cb9b0..000000000000
--- a/pkgs/by-name/s3/s3backer/fix-darwin-builds.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 303a669356fa7cd6bc95ac7076ce51b1cab3970a Mon Sep 17 00:00:00 2001
-From: Adrian Ho <the.gromgit@gmail.com>
-Date: Tue, 6 Sep 2022 10:49:10 +0800
-Subject: [PATCH] Enable macOS builds
-
-macOS requires explicit `environ` declaration.
----
- s3backer.h | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/s3backer.h b/s3backer.h
-index ccc9053..383e246 100644
---- a/s3backer.h
-+++ b/s3backer.h
-@@ -90,6 +90,10 @@
- #include <zlib.h>
- #include <fuse.h>
- 
-+#ifdef __APPLE__
-+extern char **environ;
-+#endif
-+
- #ifndef FUSE_OPT_KEY_DISCARD
- #define FUSE_OPT_KEY_DISCARD -4
- #endif
\ No newline at end of file
diff --git a/pkgs/by-name/s3/s3backer/package.nix b/pkgs/by-name/s3/s3backer/package.nix
index eb4312c0b7bc..f8c932d1cd74 100644
--- a/pkgs/by-name/s3/s3backer/package.nix
+++ b/pkgs/by-name/s3/s3backer/package.nix
@@ -4,49 +4,43 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  fuse,
+  fuse3,
   curl,
   expat,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "s3backer";
-  version = "2.1.4";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-QOTQsU2R68217eO2+2yZhBWtjAdkHuVRbCGv1JD0YLQ=";
-    rev = version;
+    hash = "sha256-bSqkgNZFevtxyaJwoVRcWWO6ZA/Ekbp2gwSJNBmjHwI=";
+    tag = finalAttrs.version;
     repo = "s3backer";
     owner = "archiecobbs";
   };
 
-  patches = [
-    # from upstream, after latest release
-    # https://github.com/archiecobbs/s3backer/commit/303a669356fa7cd6bc95ac7076ce51b1cab3970a
-    ./fix-darwin-builds.patch
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
   buildInputs = [
-    fuse
+    fuse3
     curl
     expat
   ];
 
   # AC_CHECK_DECLS doesn't work with clang
   postPatch = lib.optionalString stdenv.cc.isClang ''
-    substituteInPlace configure.ac --replace \
+    substituteInPlace configure.ac --replace-fail \
       'AC_CHECK_DECLS(fdatasync)' ""
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/archiecobbs/s3backer";
     description = "FUSE-based single file backing store via Amazon S3";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
     mainProgram = "s3backer";
   };
-}
+})
