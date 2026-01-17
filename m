From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muscle: switch to finalAttrs and fix sourceRoot
Date: Sat, 17 Jan 2026 18:58:51 +0000
Message-ID: <481120.patch.3836f8d98813@nixpkgs.nixlore.dev>
In-Reply-To: <481120@nixpkgs.nixlore.dev>
References: <481120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481120/commits/3836f8d98813983dbe47cff36ab22fb763298fbe
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the derivation to use the finalAttrs lambda form of
mkDerivation for consistency with by-name style and to avoid relying on
implicit scope. The following mechanical changes were made:

- wrap mkDerivation in (finalAttrs: { ... })
- replace rev = version with tag = finalAttrs.version
- update sourceRoot to use finalAttrs.src.name
- no functional changes to the build

This keeps the package consistent with current by-name migration
patterns and improves attribute clarity.
---
 pkgs/by-name/mu/muscle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mu/muscle/package.nix b/pkgs/by-name/mu/muscle/package.nix
index f43af73bc8dd..eccb484dbdba 100644
--- a/pkgs/by-name/mu/muscle/package.nix
+++ b/pkgs/by-name/mu/muscle/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-gccStdenv.mkDerivation rec {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "muscle";
   version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "rcedgar";
     repo = "muscle";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-NpnJziZXga/T5OavUt3nQ5np8kJ9CFcSmwyg4m6IJsk=";
   };
 
-  sourceRoot = "${src.name}/src";
+  sourceRoot = "${finalAttrs.src.name}/src";
 
   patches = [
     ./muscle-darwin-g++.patch
@@ -38,4 +38,4 @@ gccStdenv.mkDerivation rec {
       unode
     ];
   };
-}
+})
