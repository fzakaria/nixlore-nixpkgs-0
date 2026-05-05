From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/93] catppuccin-kvantum: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:36 +0000
Message-ID: <516961.patch.79d004334c85@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/79d004334c850ec9a6449313892811731dc03b9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-kvantum/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-kvantum/package.nix b/pkgs/by-name/ca/catppuccin-kvantum/package.nix
index 926aaa46dbeb..649dc87ed757 100644
--- a/pkgs/by-name/ca/catppuccin-kvantum/package.nix
+++ b/pkgs/by-name/ca/catppuccin-kvantum/package.nix
@@ -6,10 +6,7 @@
   accent ? "blue",
   variant ? "frappe",
 }:
-let
-  pname = "catppuccin-kvantum";
-in
-lib.checkListOfEnum "${pname}: theme accent"
+lib.checkListOfEnum "catppuccin-kvantum: theme accent"
   [
     "blue"
     "flamingo"
@@ -28,11 +25,11 @@ lib.checkListOfEnum "${pname}: theme accent"
   ]
   [ accent ]
   lib.checkListOfEnum
-  "${pname}: color variant" [ "latte" "frappe" "macchiato" "mocha" ] [ variant ]
+  "catppuccin-kvantum: color variant" [ "latte" "frappe" "macchiato" "mocha" ] [ variant ]
 
   stdenvNoCC.mkDerivation
   {
-    inherit pname;
+    pname = "catppuccin-kvantum";
     version = "0-unstable-2025-12-27";
 
     src = fetchFromGitHub {
