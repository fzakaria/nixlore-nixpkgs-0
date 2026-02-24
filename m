From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: fix cygwin build
Date: Tue, 24 Feb 2026 03:13:02 +0000
Message-ID: <493541.patch.0d0b7dae94cc@nixpkgs.nixlore.dev>
In-Reply-To: <493541@nixpkgs.nixlore.dev>
References: <493541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493541/commits/0d0b7dae94cc4367ddfe6a982da9193f8cab9e37
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzdata/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index a92873e965c4..0c58571de008 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  patches = lib.optionals stdenv.hostPlatform.isWindows [
+  patches = lib.optionals (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin) [
     ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
   ];
 
@@ -62,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS+=-DHAVE_SYMLINK=0"
     "CFLAGS+=-DRESERVE_STD_EXT_IDS"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isCygwin [
+    "CFLAGS+=-DHAVE_GETRESUID=0"
+    "CFLAGS+=-DHAVE_ISSETUGID=1"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     "CFLAGS+=-DNETBSD_INSPIRED=0"
     "CFLAGS+=-DSTD_INSPIRED=0"
