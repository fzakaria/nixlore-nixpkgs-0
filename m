From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/68] atomic-swap: refactor
Date: Fri, 06 Feb 2026 21:29:35 +0000
Message-ID: <487760.patch.24d480f58f96@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/24d480f58f9623f36064154adaac72e92c7c16ee
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/at/atomic-swap/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/at/atomic-swap/package.nix b/pkgs/by-name/at/atomic-swap/package.nix
index 0d3d52c2f62d..37c1125600bb 100644
--- a/pkgs/by-name/at/atomic-swap/package.nix
+++ b/pkgs/by-name/at/atomic-swap/package.nix
@@ -7,17 +7,14 @@
   monero-cli,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "atomic-swap";
   version = "0.4.3";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "AthanorLabs";
     repo = "atomic-swap";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-MOylUZ6BrvlxUrsZ5gg3JzW9ROG5UXeGhq3YoPZKdHs=";
   };
 
@@ -42,7 +39,7 @@ buildGoModule {
 
   meta = {
     homepage = "https://github.com/AthanorLabs/atomic-swap";
-    changelog = "https://github.com/AthanorLabs/atomic-swap/releases/tag/v${version}";
+    changelog = "https://github.com/AthanorLabs/atomic-swap/releases/tag/v${finalAttrs.version}";
     description = "ETH-XMR atomic swap implementation";
     license = with lib.licenses; [ lgpl3Only ];
     maintainers = with lib.maintainers; [
@@ -50,4 +47,4 @@ buildGoModule {
       lord-valen
     ];
   };
-}
+})
