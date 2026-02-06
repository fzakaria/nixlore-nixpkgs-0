From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/68] ts_query_ls: refactor
Date: Fri, 06 Feb 2026 21:30:32 +0000
Message-ID: <487760.patch.f2537eac62ab@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/f2537eac62ab510227b05bd494635b0af8c3c709
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ts/ts_query_ls/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ts/ts_query_ls/package.nix b/pkgs/by-name/ts/ts_query_ls/package.nix
index d5cc9fd2c8cc..4b65c92f136e 100644
--- a/pkgs/by-name/ts/ts_query_ls/package.nix
+++ b/pkgs/by-name/ts/ts_query_ls/package.nix
@@ -4,17 +4,14 @@
   fetchFromGitHub,
   cmake,
 }:
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ts_query_ls";
   version = "3.15.1";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "ribru17";
     repo = "ts_query_ls";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-m3jtaVYy/mNhM584asctI9ZUdaHvPr3ULRHYmmyKsLA=";
   };
 
@@ -25,9 +22,9 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "LSP implementation for Tree-sitter's query files";
     homepage = "https://github.com/ribru17/ts_query_ls";
-    changelog = "https://github.com/ribru17/ts_query_ls/releases/tag/v${version}";
+    changelog = "https://github.com/ribru17/ts_query_ls/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ribru17 ];
     mainProgram = "ts_query_ls";
   };
-}
+})
