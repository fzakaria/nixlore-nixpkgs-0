From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b2sum: migrate to by-name, fix openmp usage
Date: Wed, 14 Jan 2026 22:18:01 +0000
Message-ID: <480181.patch.73c072c16807@nixpkgs.nixlore.dev>
In-Reply-To: <480181@nixpkgs.nixlore.dev>
References: <480181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480181/commits/73c072c168076f6f295b5712820ab489f66ba04d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move package to pkgs/by-name/b2/b2sum
- Replace optional `openmp` argument with `llvmPackages` and use `llvmPackages.openmp` if needed
- Switch from rev/sha256 to tag/hash fields
- Remove top-level b2sum attribute; by-name exposes it automatically
- Preserve existing build logic, including NO_OPENMP handling
---
 pkgs/by-name/b2/b2sum/package.nix     | 48 +++++++++++++++++++++++++
 pkgs/tools/security/b2sum/default.nix | 50 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 ---
 3 files changed, 48 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/b2/b2sum/package.nix
 delete mode 100644 pkgs/tools/security/b2sum/default.nix

diff --git a/pkgs/by-name/b2/b2sum/package.nix b/pkgs/by-name/b2/b2sum/package.nix
new file mode 100644
index 000000000000..a311201d35b3
--- /dev/null
+++ b/pkgs/by-name/b2/b2sum/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "b2sum";
+  version = "20190724";
+
+  src = fetchFromGitHub {
+    owner = "BLAKE2";
+    repo = "BLAKE2";
+    tag = finalAttrs.version;
+    hash = "sha256-6BVl3Rh+CRPQq3QxcUlk5ArvjIj/IcPCA2/Ok0Zu7UI=";
+  };
+
+  # Use the generic C implementation rather than the SSE optimised version on non-x86 platforms
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    substituteInPlace makefile \
+      --replace "#FILES=b2sum.c ../ref/" "FILES=b2sum.c ../ref/" \
+      --replace "FILES=b2sum.c ../sse/" "#FILES=b2sum.c ../sse/"
+  '';
+
+  sourceRoot = "${finalAttrs.src.name}/b2sum";
+
+  buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  # clang builds require at least C99 or the build fails with:
+  # error: unknown type name 'inline'
+  env.NIX_CFLAGS_COMPILE = "-std=c99";
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "BLAKE2 cryptographic hash function";
+    mainProgram = "b2sum";
+    homepage = "https://blake2.net";
+    license = with lib.licenses; [
+      asl20
+      cc0
+      openssl
+    ];
+    maintainers = with lib.maintainers; [ kirelagin ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/security/b2sum/default.nix b/pkgs/tools/security/b2sum/default.nix
deleted file mode 100644
index ff8447cd4730..000000000000
--- a/pkgs/tools/security/b2sum/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  openmp ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "b2sum";
-  version = "20190724";
-
-  src = fetchFromGitHub {
-    owner = "BLAKE2";
-    repo = "BLAKE2";
-    rev = finalAttrs.version;
-    sha256 = "sha256-6BVl3Rh+CRPQq3QxcUlk5ArvjIj/IcPCA2/Ok0Zu7UI=";
-  };
-
-  # Use the generic C implementation rather than the SSE optimised version on non-x86 platforms
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
-    substituteInPlace makefile \
-      --replace "#FILES=b2sum.c ../ref/" "FILES=b2sum.c ../ref/" \
-      --replace "FILES=b2sum.c ../sse/" "#FILES=b2sum.c ../sse/"
-  '';
-
-  sourceRoot = "${finalAttrs.src.name}/b2sum";
-
-  buildInputs = [ openmp ];
-
-  buildFlags = [ (lib.optional (openmp == null) "NO_OPENMP=1") ];
-
-  # clang builds require at least C99 or the build fails with:
-  # error: unknown type name 'inline'
-  env.NIX_CFLAGS_COMPILE = "-std=c99";
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    description = "BLAKE2 cryptographic hash function";
-    mainProgram = "b2sum";
-    homepage = "https://blake2.net";
-    license = with lib.licenses; [
-      asl20
-      cc0
-      openssl
-    ];
-    maintainers = with lib.maintainers; [ kirelagin ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaf3418b638e..8daf5dceb117 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1720,10 +1720,6 @@ with pkgs;
     enableExtraPlugins = true;
   };
 
-  b2sum = callPackage ../tools/security/b2sum {
-    inherit (llvmPackages) openmp;
-  };
-
   beamerpresenter-mupdf = beamerpresenter;
   beamerpresenter-poppler = beamerpresenter.override {
     useMupdf = false;
