From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] avbroot: use finalAttrs
Date: Thu, 26 Nov 2026 15:13:08 +0000
Message-ID: <593679.patch.379a7dff4e16@nixpkgs.nixlore.dev>
In-Reply-To: <593679@nixpkgs.nixlore.dev>
References: <593679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593679/commits/379a7dff4e16583e3149b793e68c00bc13f2cb4a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avbroot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
index e657fe75660f..131aecd1d2b6 100644
--- a/pkgs/by-name/av/avbroot/package.nix
+++ b/pkgs/by-name/av/avbroot/package.nix
@@ -8,14 +8,14 @@
   stdenv,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "avbroot";
   version = "3.39.1";
 
   src = fetchFromGitHub {
     owner = "chenxiaolong";
     repo = "avbroot";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-n4BI0GkUc8tF1nDO8NYtbi376wEHN08FNC7D/ew6D7w=";
   };
 
@@ -31,9 +31,9 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Sign (and root) Android A/B OTAs with custom keys while preserving Android Verified Boot";
     homepage = "https://github.com/chenxiaolong/avbroot";
-    changelog = "https://github.com/chenxiaolong/avbroot/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/chenxiaolong/avbroot/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ oluceps ];
     mainProgram = "avbroot";
   };
-}
+})
