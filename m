From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/68] serpl: refactor
Date: Fri, 06 Feb 2026 21:30:25 +0000
Message-ID: <487760.patch.6691ff867083@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/6691ff867083bef6aa4677f76ce39fd4f023189f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/se/serpl/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/se/serpl/package.nix b/pkgs/by-name/se/serpl/package.nix
index 2f59b87f87f3..74a774a956e0 100644
--- a/pkgs/by-name/se/serpl/package.nix
+++ b/pkgs/by-name/se/serpl/package.nix
@@ -8,16 +8,15 @@
   ripgrep,
   versionCheckHook,
 }:
-let
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "serpl";
   version = "0.3.4";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
+
   src = fetchFromGitHub {
     owner = "yassinebridi";
     repo = "serpl";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-lEvUS1RlZ4CvervzyfODsFqRJAiA6PyLNUVWhSoPMDY=";
   };
 
@@ -53,4 +52,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ NotAShelf ];
     mainProgram = "serpl";
   };
-}
+})
