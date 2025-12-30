From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "findutils: set passthru.updateScript"
Date: Tue, 30 Dec 2025 13:44:21 +0000
Message-ID: <475316.patch.677996dccd66@nixpkgs.nixlore.dev>
In-Reply-To: <475316@nixpkgs.nixlore.dev>
References: <475316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475316/commits/677996dccd66627b5ed37a89dd0b4b1268134afa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5b3ef25fdc74603f08df8f48bfdbb777dfe308a6.

Does not eval when run.
---
 pkgs/tools/misc/findutils/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index a93cb12a5e16..083c38138fdc 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -4,7 +4,6 @@
   fetchurl,
   updateAutotoolsGnuConfigScriptsHook,
   coreutils,
-  directoryListingUpdater,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -76,11 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
   # or you can check libc/include/sys/cdefs.h in bionic source code
   hardeningDisable = lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
-  passthru.updateScript = directoryListingUpdater {
-    inherit (finalAttrs) pname version;
-    url = "https://ftp.gnu.org/gnu/findutils/";
-  };
-
   meta = {
     homepage = "https://www.gnu.org/software/findutils/";
     description = "GNU Find Utilities, the basic directory searching utilities of the GNU operating system";
