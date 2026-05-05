From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/93] catppuccin-gtk: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:35 +0000
Message-ID: <516961.patch.87c7b458a6ef@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/87c7b458a6efa843e373693deecb0e95e54d313c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-gtk/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-gtk/package.nix b/pkgs/by-name/ca/catppuccin-gtk/package.nix
index 256f5d549fe3..e5a6d5b9bc82 100644
--- a/pkgs/by-name/ca/catppuccin-gtk/package.nix
+++ b/pkgs/by-name/ca/catppuccin-gtk/package.nix
@@ -46,26 +46,26 @@ let
     "mocha"
   ];
 
-  pname = "catppuccin-gtk";
   version = "1.0.3";
 in
 
-lib.checkListOfEnum "${pname}: theme accent" validAccents accents lib.checkListOfEnum
-  "${pname}: color variant"
+lib.checkListOfEnum "catppuccin-gtk: theme accent" validAccents accents lib.checkListOfEnum
+  "catppuccin-gtk: color variant"
   validVariants
   [ variant ]
   lib.checkListOfEnum
-  "${pname}: size variant"
+  "catppuccin-gtk: size variant"
   validSizes
   [ size ]
   lib.checkListOfEnum
-  "${pname}: tweaks"
+  "catppuccin-gtk: tweaks"
   validTweaks
   tweaks
 
   stdenvNoCC.mkDerivation
   {
-    inherit pname version;
+    pname = "catppuccin-gtk";
+    inherit version;
 
     src = fetchFromGitHub {
       owner = "catppuccin";
