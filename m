From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: 4.2 -> 4.3
Date: Sun, 30 Aug 2026 10:42:22 +0000
Message-ID: <557973.patch.ebfb44ab79ed@nixpkgs.nixlore.dev>
In-Reply-To: <557973@nixpkgs.nixlore.dev>
References: <557973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557973/commits/ebfb44ab79ed050ecd5d29abe1e314cfd94baaaf
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/fix-plt-rel.patch | 11 ---------
 pkgs/by-name/x2/x265/package.nix       | 32 +++++++++++++-------------
 2 files changed, 16 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/x2/x265/fix-plt-rel.patch

diff --git a/pkgs/by-name/x2/x265/fix-plt-rel.patch b/pkgs/by-name/x2/x265/fix-plt-rel.patch
deleted file mode 100644
index 23b5472bea4f..000000000000
--- a/pkgs/by-name/x2/x265/fix-plt-rel.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/common/x86/cpu-a.asm
-+++ b/common/x86/cpu-a.asm
-@@ -177,7 +177,7 @@ cglobal safe_intel_cpu_indicator_init
- %if WIN64
-     lea rax, [intel_cpu_indicator_init]
-     call rax
--%elif FORMAT_ELF
-+%elif UNIX64 && FORMAT_ELF
-     call [rel intel_cpu_indicator_init wrt ..plt]
- %else
-     call intel_cpu_indicator_init
diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 4a47737d6eaa..3daef8952b36 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -2,11 +2,9 @@
   lib,
   gccStdenv,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
   nasm,
-  fetchpatch,
-  fetchpatch2,
 
   # NUMA support enabled by default on NUMA platforms:
   numaSupport ? (
@@ -36,18 +34,18 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "x265";
-  version = "4.2";
+  version = "4.3";
 
   outputs = [
     "out"
     "dev"
   ];
 
-  # Check that x265Version.txt contains the expected version number
-  # whether we fetch a source tarball or a tag from the git repo
-  src = fetchurl {
-    url = "https://bitbucket.org/multicoreware/x265_git/downloads/x265_${finalAttrs.version}.tar.gz";
-    hash = "sha256-QLHqBFPgMJ8OupNODd9TP49ilZZmeeiJTo8cHI1eEhA=";
+  src = fetchFromGitHub {
+    owner = "Multicorewareinc";
+    repo = "x265";
+    tag = finalAttrs.version;
+    hash = "sha256-3bBggPwHwMNx3Dkfq6QcgITrYir5+rKiKduXoZUVi18=";
   };
 
   patches = [
@@ -55,17 +53,19 @@ stdenv.mkDerivation (finalAttrs: {
     # fix compilation with gcc15
     # https://bitbucket.org/multicoreware/x265_git/pull-requests/36
     ./gcc15-fixes.patch
-    # fix i686-linux build
-    # https://bitbucket.org/multicoreware/x265_git/issues/1030
-    ./fix-plt-rel.patch
   ];
 
-  sourceRoot = "x265_${finalAttrs.version}/source";
+  sourceRoot = "${finalAttrs.src.name}/source";
 
   postPatch = ''
-    substituteInPlace cmake/Version.cmake \
-      --replace-fail "unknown" "${finalAttrs.version}" \
-      --replace-fail "0.0" "${finalAttrs.version}"
+    # x265Version.txt at the Git tag lags behind the release; regenerate it
+    # so cmake reports the correct version (fetchFromGitHub uses the tag
+    # archive, not the release tarball)
+    chmod +w ../x265Version.txt
+    cat > ../x265Version.txt <<EOF
+    releasetag: ${finalAttrs.version}
+    releasetagdistance: 0
+    EOF
   ''
   # There is broken and complicated logic when setting X265_LATEST_TAG for
   # mingwW64 builds. This bypasses the logic by setting it at the end of the
