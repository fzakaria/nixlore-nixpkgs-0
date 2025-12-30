From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "gzip: set passthru.updateScript"
Date: Tue, 30 Dec 2025 13:44:20 +0000
Message-ID: <475316.patch.04d1ee368bfa@nixpkgs.nixlore.dev>
In-Reply-To: <475316@nixpkgs.nixlore.dev>
References: <475316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475316/commits/04d1ee368bfa5e87d0962cd9a6b241046c8758f1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 63a72682ee627c972810d0b81fb48e85f15a193d.

Does not eval when run.
---
 pkgs/tools/compression/gzip/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index e424c911dfff..0bd5a47cd29b 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -5,7 +5,6 @@
   makeShellWrapper,
   updateAutotoolsGnuConfigScriptsHook,
   runtimeShellPackage,
-  directoryListingUpdater,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -61,13 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "\''${GZIP_NO_TIMESTAMPS:+-n}"
   '';
 
-  passthru = {
-    updateScript = directoryListingUpdater {
-      inherit (finalAttrs) pname version;
-      url = "https://ftp.gnu.org/gnu/gzip/";
-    };
-  };
-
   meta = {
     homepage = "https://www.gnu.org/software/gzip/";
     description = "GNU zip compression program";
