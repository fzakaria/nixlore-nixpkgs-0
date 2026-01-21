From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdscript-formatter: fix hash, remove `.git` from `src`
Date: Wed, 21 Jan 2026 15:57:28 +0000
Message-ID: <482330.patch.61d37580b28a@nixpkgs.nixlore.dev>
In-Reply-To: <482330@nixpkgs.nixlore.dev>
References: <482330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482330/commits/61d37580b28a674d0be97bb8ddcea62608e0cf19
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this, rebuilding `src` multiple times sometimes resulted in
different hashes due to differences in `.git`.

Hydra: https://hydra.nixos.org/build/319210955
---
 pkgs/by-name/gd/gdscript-formatter/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
index 82aa6f6ae057..51ff27505dee 100644
--- a/pkgs/by-name/gd/gdscript-formatter/package.nix
+++ b/pkgs/by-name/gd/gdscript-formatter/package.nix
@@ -14,9 +14,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GDQuest";
     repo = "GDScript-formatter";
     tag = finalAttrs.version;
-    hash = "sha256-nnLVmd7wVHdDcAnyCHCVYckmbzMdSGIVL2iSgDC+9cs=";
+    hash = "sha256-V9zrL2Aku5e+9McXpXdXvsGJKjqVXIIaAsoAF2xHB4g=";
     # Needed due to .gitattributes being used for the Godot addon and export-ignoring all files
     deepClone = true;
+    # Avoid hash differences due to differences in .git
+    leaveDotGit = false;
   };
 
   cargoHash = "sha256-xqGmv/e1Ch/EqutIb2claiJ8fQGDDdOriOZdt8SR8mw=";
