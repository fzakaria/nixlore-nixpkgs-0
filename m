From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/68] e1s: refactor
Date: Fri, 06 Feb 2026 21:29:47 +0000
Message-ID: <487760.patch.fff95cd395db@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/fff95cd395db1ee08b7186c6466444f14e28827c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/e1/e1s/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
index b40784340e05..e8a3c4ac3744 100644
--- a/pkgs/by-name/e1/e1s/package.nix
+++ b/pkgs/by-name/e1/e1s/package.nix
@@ -3,17 +3,14 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-let
+buildGoModule (finalAttrs: {
   pname = "e1s";
   version = "1.0.53";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "keidarcy";
     repo = "e1s";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Cy/aZVO6xM1oCeyT6x1O+otbUZ5lS90fl3iZzkf02QM=";
   };
 
@@ -22,7 +19,7 @@ buildGoModule {
   meta = {
     description = "Easily Manage AWS ECS Resources in Terminal";
     homepage = "https://github.com/keidarcy/e1s";
-    changelog = "https://github.com/keidarcy/e1s/releases/tag/v${version}";
+    changelog = "https://github.com/keidarcy/e1s/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "e1s";
     maintainers = with lib.maintainers; [
@@ -30,4 +27,4 @@ buildGoModule {
       carlossless
     ];
   };
-}
+})
