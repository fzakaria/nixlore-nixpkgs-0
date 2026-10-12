From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdo: add riscv64-linux support
Date: Mon, 12 Oct 2026 13:02:30 +0000
Message-ID: <573187.patch.fa965883de48@nixpkgs.nixlore.dev>
In-Reply-To: <573187@nixpkgs.nixlore.dev>
References: <573187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573187/commits/fa965883de48719d2c6a2bee1f950628261e6d6f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdo/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vd/vdo/package.nix b/pkgs/by-name/vd/vdo/package.nix
index e0d8106c8b59..69924d248da7 100644
--- a/pkgs/by-name/vd/vdo/package.nix
+++ b/pkgs/by-name/vd/vdo/package.nix
@@ -9,14 +9,15 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vdo";
   version = "8.3.2.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dm-vdo";
     repo = "vdo";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-y3u9f17jMV9dwhfJrsW/GOqszVNvPLDyETfku1t3Djo=";
   };
 
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
     pyyaml
   ];
 
-  pythonPath = propagatedBuildInputs;
+  pythonPath = finalAttrs.propagatedBuildInputs;
 
   makeFlags = [
     "DESTDIR=${placeholder "out"}"
@@ -47,6 +48,11 @@ stdenv.mkDerivation rec {
     "python3_sitelib=${python3.sitePackages}"
   ];
 
+  # riscv64 GCC reports -Wcast-align, which the Makefiles turn into errors with -Werror
+  env = lib.optionalAttrs stdenv.hostPlatform.isRiscV64 {
+    NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
+  };
+
   enableParallelBuilding = true;
 
   postInstall = ''
@@ -59,15 +65,16 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/dm-vdo/vdo";
     description = "Set of userspace tools for managing pools of deduplicated and/or compressed block storage";
-    # platforms are defined in https://github.com/dm-vdo/vdo/blob/master/utils/uds/atomicDefs.h
+    # platforms need a memory fence in https://github.com/dm-vdo/vdo/blob/master/utils/uds/linux/atomic.h
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
       "s390-linux"
       "powerpc64-linux"
       "powerpc64le-linux"
+      "riscv64-linux"
     ];
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
   };
-}
+})
