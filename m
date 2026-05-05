From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/93] catppuccin-papirus-folders: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:37 +0000
Message-ID: <516961.patch.f0e43cbc3b05@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/f0e43cbc3b0541dc0ac4bd4daa7774f70b6878b9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-papirus-folders/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
index 6292184270fe..08b87e66aa45 100644
--- a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
+++ b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
@@ -32,7 +32,6 @@ let
     "macchiato"
     "mocha"
   ];
-  pname = "catppuccin-papirus-folders";
 
   # Fetch the papirus-folders script from upstream
   # Per instructions in the papirus-folders project.
@@ -43,13 +42,14 @@ let
     executable = true;
   };
 in
-lib.checkListOfEnum "${pname}: accent colors" validAccents [ accent ] lib.checkListOfEnum
-  "${pname}: flavors"
+lib.checkListOfEnum "catppuccin-papirus-folders: accent colors" validAccents [ accent ]
+  lib.checkListOfEnum
+  "catppuccin-papirus-folders: flavors"
   validFlavors
   [ flavor ]
   stdenvNoCC.mkDerivation
   {
-    inherit pname;
+    pname = "catppuccin-papirus-folders";
     version = "0-unstable-2024-08-06";
 
     src = fetchFromGitHub {
