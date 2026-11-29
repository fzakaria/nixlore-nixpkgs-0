From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouseless: 0.2.0 -> 0.4.0; add ulysseszhan to maintainers
Date: Sun, 29 Nov 2026 05:50:05 +0000
Message-ID: <594898.patch.927c204391ae@nixpkgs.nixlore.dev>
In-Reply-To: <594898@nixpkgs.nixlore.dev>
References: <594898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594898/commits/927c204391aea9cecbea6a906c8c4a0a91e0ac7a
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/mo/mouseless/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
index 84e50ab78cc6..b9763629a997 100644
--- a/pkgs/by-name/mo/mouseless/package.nix
+++ b/pkgs/by-name/mo/mouseless/package.nix
@@ -2,21 +2,27 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "mouseless";
-  version = "0.2.0";
+  version = "0.4.0";
 
-  vendorHash = "sha256-2q7L9BVcAaT4h/vUcNjVc5nOAFnb4J3WabcEGxI+hsA=";
+  vendorHash = "sha256-X5qNtvUMM5UFcH7zAryAU/WnBUpkNpY+KwA/Hy1U+OQ=";
 
   src = fetchFromGitHub {
     owner = "jbensmann";
     repo = "mouseless";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iDSTV2ugvHoBuQWmMg2ILXP/Mlt7eq5B2dVaB0jwJOE=";
+    hash = "sha256-iWGxtx76+Fwuo3+SJ/mklu/4nLG/rbgF7/jF+2zME2g=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Replacement for the mouse in Linux";
     longDescription = ''
@@ -26,7 +32,10 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/jbensmann/mouseless";
     changelog = "https://github.com/jbensmann/mouseless/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ imsuck ];
+    maintainers = with lib.maintainers; [
+      imsuck
+      ulysseszhan
+    ];
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "mouseless";
