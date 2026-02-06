From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/68] asm-lsp: refactor
Date: Fri, 06 Feb 2026 21:29:34 +0000
Message-ID: <487760.patch.cd7c5661f920@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/cd7c5661f920691158759cda52d7398a2cb0d539
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/as/asm-lsp/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
index 226d4ddf51eb..d65ad4b8a0bc 100644
--- a/pkgs/by-name/as/asm-lsp/package.nix
+++ b/pkgs/by-name/as/asm-lsp/package.nix
@@ -6,17 +6,15 @@
   pkg-config,
   openssl,
 }:
-let
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asm-lsp";
   version = "0.10.1";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "bergercookie";
     repo = "asm-lsp";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-vEilIoIK6fxZBhmyDueP2zvbh1/t2wd4cnq/0y6p+TI=";
   };
 
@@ -42,4 +40,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "asm-lsp";
     platforms = lib.platforms.unix;
   };
-}
+})
