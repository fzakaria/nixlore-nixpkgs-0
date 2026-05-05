From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/93] catppuccin-plymouth: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:38 +0000
Message-ID: <516961.patch.ac5c1486a69d@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ac5c1486a69d20faa208f0bafa384071c812906e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-plymouth/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
index d3890431bbdf..bc71574ac06e 100644
--- a/pkgs/by-name/ca/catppuccin-plymouth/package.nix
+++ b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
@@ -7,7 +7,6 @@
 }:
 
 let
-  pname = "catppuccin-plymouth";
   validVariants = [
     "latte"
     "frappe"
@@ -15,10 +14,10 @@ let
     "mocha"
   ];
 in
-assert lib.assertOneOf "${pname}: color variant" variant validVariants;
+assert lib.assertOneOf "catppuccin-plymouth: color variant" variant validVariants;
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit pname;
+  pname = "catppuccin-plymouth";
   version = "0-unstable-2026-04-28";
 
   src = fetchFromGitHub {
