From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/68] grip-grab: refactor
Date: Fri, 06 Feb 2026 21:29:58 +0000
Message-ID: <487760.patch.6f15eed5033e@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/6f15eed5033e63217dbcce74699cded314c2d975
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gr/grip-grab/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/grip-grab/package.nix b/pkgs/by-name/gr/grip-grab/package.nix
index 4d8d234ef980..24ca29a163df 100644
--- a/pkgs/by-name/gr/grip-grab/package.nix
+++ b/pkgs/by-name/gr/grip-grab/package.nix
@@ -3,17 +3,15 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-let
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "grip-grab";
   version = "0.6.7";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "alexpasmantier";
     repo = "grip-grab";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-e7duLL4tjW+11jXUqU6sqoKTAPGkH81iDCfjtNcnd4I=";
   };
 
@@ -29,4 +27,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "gg";
   };
-}
+})
