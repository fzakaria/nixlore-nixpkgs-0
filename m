From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antares: fix build by pinning to nodejs_22
Date: Mon, 05 Jan 2026 12:41:16 +0000
Message-ID: <477140.patch.df570cc38b11@nixpkgs.nixlore.dev>
In-Reply-To: <477140@nixpkgs.nixlore.dev>
References: <477140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477140/commits/df570cc38b1149bdb88213d4f8f1f4789e262e27
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antares/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index a83b1f09bede..be56fc44203a 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -3,7 +3,7 @@
   lib,
   buildNpmPackage,
   electron,
-  nodejs,
+  nodejs_22,
   makeDesktopItem,
   copyDesktopItems,
   icoutils,
@@ -29,7 +29,9 @@ buildNpmPackage rec {
     ./npm-lock.patch
   ];
 
-  buildInputs = [ nodejs ];
+  nodejs = nodejs_22;
+
+  buildInputs = [ nodejs_22 ];
 
   nativeBuildInputs = [
     copyDesktopItems
