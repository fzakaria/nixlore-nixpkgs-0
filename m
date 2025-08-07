From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gperftools: 2.15 -> 2.17
Date: Thu, 07 Aug 2025 07:48:46 +0000
Message-ID: <431675.patch.05320d369bd1@nixpkgs.nixlore.dev>
In-Reply-To: <431675@nixpkgs.nixlore.dev>
References: <431675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431675/commits/05320d369bd1f95b83db782e8ce10796f999250c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/gperftools/gperftools/releases/tag/gperftools-2.17
- https://github.com/gperftools/gperftools/releases/tag/gperftools-2.16

The TLS patch needed updating:
- https://src.fedoraproject.org/rpms/gperftools/blob/88ce8ee43a12b1a8146781a1b4d9abbd8df8af0e/f/gperftools-2.17-disable-generic-dynamic-tls.patch

Notable changes:
- pprof was removed -> no more perl dependency
- google/ headers were removed after "long deprecation" upstream
---
 pkgs/by-name/gp/gperftools/package.nix | 29 ++++++++++++--------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gp/gperftools/package.nix b/pkgs/by-name/gp/gperftools/package.nix
index 6a4fe6e6af6c..5875bf80311c 100644
--- a/pkgs/by-name/gp/gperftools/package.nix
+++ b/pkgs/by-name/gp/gperftools/package.nix
@@ -5,36 +5,32 @@
   fetchpatch,
   autoreconfHook,
   libunwind,
-  perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gperftools";
-  version = "2.15";
+  version = "2.17";
 
   src = fetchFromGitHub {
     owner = "gperftools";
     repo = "gperftools";
-    rev = "gperftools-${version}";
-    sha256 = "sha256-3ibr8AHzo7txX1U+9oOWA60qeeJs/OGeevv+sgBwQa0=";
+    tag = "gperftools-${finalAttrs.version}";
+    sha256 = "sha256-Tm+sYKwFSHAxOALgr9UGv7vBMlWqUymXsvNu7Sku6Kk=";
   };
 
   patches = [
     # Add the --disable-general-dynamic-tls configure option:
     # https://bugzilla.redhat.com/show_bug.cgi?id=1483558
     (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/gperftools/raw/f62d87a34f56f64fb8eb86727e34fbc2d3f5294a/f/gperftools-2.7.90-disable-generic-dynamic-tls.patch";
-      sha256 = "02falhpaqkl27hl1dib4yvmhwsddmgbw0krb46w31fyf3awb2ydv";
+      url = "https://src.fedoraproject.org/rpms/gperftools/raw/88ce8ee43a12b1a8146781a1b4d9abbd8df8af0e/f/gperftools-2.17-disable-generic-dynamic-tls.patch";
+      hash = "sha256-IOLUf9mCEA+fVSJKU94akcnXTIm7+t+S9cjBHsEDwFA=";
     })
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
   # tcmalloc uses libunwind in a way that works correctly only on non-ARM dynamically linked linux
-  buildInputs = [
-    perl
-  ]
-  ++ lib.optional (
+  buildInputs = lib.optional (
     stdenv.hostPlatform.isLinux && !(stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isStatic)
   ) libunwind;
 
@@ -54,11 +50,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/gperftools/gperftools/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/gperftools/gperftools";
     description = "Fast, multi-threaded malloc() and nifty performance analysis tools";
-    platforms = platforms.all;
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ vcunat ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vcunat ];
   };
-}
+})
