From: "Melody Renata" <me@lovingmelody.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lug-helper: 4.4 -> 4.6
Date: Sat, 01 Nov 2025 13:49:12 +0000
Message-ID: <457548.patch.eb289f518af8@nixpkgs.nixlore.dev>
In-Reply-To: <457548@nixpkgs.nixlore.dev>
References: <457548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457548/commits/eb289f518af895ac0025356e639510c472c463ad
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/starcitizen-lug/lug-helper/compare/v4.4...v4.6

* Correct package name by defining `pname` instead of `name`
* Add missing dependency `winetricks`
---
 pkgs/by-name/lu/lug-helper/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
index a5eb885d428e..a2b97bc79b94 100644
--- a/pkgs/by-name/lu/lug-helper/package.nix
+++ b/pkgs/by-name/lu/lug-helper/package.nix
@@ -10,17 +10,18 @@
   unzip,
   cabextract,
   libnotify,
+  winetricks,
   fetchFromGitHub,
   nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
-  name = "lug-helper";
-  version = "4.4";
+  pname = "lug-helper";
+  version = "4.6";
   src = fetchFromGitHub {
     owner = "starcitizen-lug";
     repo = "lug-helper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wYNYgwcves9nmUccDQPGekVt3BIB4QE/t6l9vUwXYUs=";
+    hash = "sha256-E8SSsAI9GvTTY121si6SsnbxXnlcc05nB+USrOdCDOw=";
   };
 
   buildInputs = [
@@ -61,6 +62,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           cabextract
           unzip
           libnotify
+          winetricks
         ]
       } \
       --prefix XDG_DATA_DIRS : "$out"
