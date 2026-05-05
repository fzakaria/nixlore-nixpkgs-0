From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/93] catppuccin: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:39 +0000
Message-ID: <516961.patch.4432bdc7d355@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/4432bdc7d355f5f2b214e7140b4d2b986748ef0e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index d38502cc5d7f..38c6435d36c3 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -31,8 +31,6 @@ in
   themeList ? validThemes,
 }:
 let
-  pname = "catppuccin";
-
   validAccents = [
     "rosewater"
     "flamingo"
@@ -219,18 +217,18 @@ let
     };
   };
 in
-lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListOfEnum
-  "${pname}: accent"
+lib.checkListOfEnum "catppuccin: variant" validVariants [ variant ] lib.checkListOfEnum
+  "catppuccin: accent"
   validAccents
   [ accent ]
   lib.checkListOfEnum
-  "${pname}: themes"
+  "catppuccin: themes"
   validThemes
   themeList
 
   stdenvNoCC.mkDerivation
   {
-    inherit pname;
+    pname = "catppuccin";
     version = "0-unstable-2026-03-24";
 
     srcs = selectedSources;
