From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vobcopy: 1.2.1-unstable-2023-08-29 -> 1.2.4, adopt
Date: Mon, 21 Sep 2026 04:29:39 +0000
Message-ID: <565413.patch.efcc9a909945@nixpkgs.nixlore.dev>
In-Reply-To: <565413@nixpkgs.nixlore.dev>
References: <565413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565413/commits/efcc9a909945b305f7bcbf3396803d9d6a44d247
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/barak/vobcopy/compare/cb560b3a67358f51d51ecc0e511f49f09f304a13...1.2.4

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/vo/vobcopy/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vo/vobcopy/package.nix b/pkgs/by-name/vo/vobcopy/package.nix
index 61a073f1d1d9..106385603214 100644
--- a/pkgs/by-name/vo/vobcopy/package.nix
+++ b/pkgs/by-name/vo/vobcopy/package.nix
@@ -8,15 +8,15 @@
   libdvdcss,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vobcopy";
-  version = "1.2.1-unstable-2023-08-29";
+  version = "1.2.4";
 
   src = fetchFromGitHub {
     owner = "barak";
     repo = "vobcopy";
-    rev = "cb560b3a67358f51d51ecc0e511f49f09f304a13";
-    hash = "sha256-2EtSO39yOFoCZ5GMqtp+SvmzqSevlqYDo73p0lVHZ3o=";
+    tag = finalAttrs.version;
+    hash = "sha256-MuS/a0CYqui3CZW98OIUvOMA9oDFFPzoKIeG6eCGTzo=";
   };
 
   # Based on https://github.com/barak/vobcopy/issues/14, but also fixes
@@ -33,11 +33,14 @@ stdenv.mkDerivation {
     libdvdcss
   ];
 
+  doCheck = true;
+
   meta = {
     description = "Copies DVD .vob files to harddisk, decrypting them on the way";
     homepage = "https://github.com/barak/vobcopy";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.ryand56 ];
     mainProgram = "vobcopy";
   };
-}
+})
