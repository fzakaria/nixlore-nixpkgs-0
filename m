From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] file: add musl build to passthru.tests
Date: Sun, 20 Sep 2026 02:08:20 +0000
Message-ID: <565106.patch.780932049b42@nixpkgs.nixlore.dev>
In-Reply-To: <565106@nixpkgs.nixlore.dev>
References: <565106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565106/commits/780932049b42948653305433dd1edae27016a334
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/file/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/file/package.nix b/pkgs/by-name/fi/file/package.nix
index c2b339fbfbce..9e1f9ddb492b 100644
--- a/pkgs/by-name/fi/file/package.nix
+++ b/pkgs/by-name/fi/file/package.nix
@@ -8,6 +8,7 @@
   libgnurx ? windows.libgnurx,
   updateAutotoolsGnuConfigScriptsHook,
   testers,
+  pkgsMusl ? { }, # default to empty set to avoid CI fails with allowVariants = false
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -57,7 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     !lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform
   ) "FILE_COMPILE=${lib.getExe buildPackages.file}";
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    musl = pkgsMusl.file or null;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   __structuredAttrs = true;
 
