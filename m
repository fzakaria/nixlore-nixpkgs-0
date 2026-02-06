From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/68] spotlight-downloader: refactor
Date: Fri, 06 Feb 2026 21:30:26 +0000
Message-ID: <487760.patch.07b05470e503@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/07b05470e50321fefc931851bb94b8d51bd6f71e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/sp/spotlight-downloader/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spotlight-downloader/package.nix b/pkgs/by-name/sp/spotlight-downloader/package.nix
index 96e8d8b89b46..be633bc163a9 100644
--- a/pkgs/by-name/sp/spotlight-downloader/package.nix
+++ b/pkgs/by-name/sp/spotlight-downloader/package.nix
@@ -7,17 +7,14 @@
   makeWrapper,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "spotlight-downloader";
   version = "1.5.0";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "ORelio";
     repo = "Spotlight-Downloader";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-wGblbLBfH/sjUsz+hcg7OOWFavJ0k4piU/ypBEodvpY=";
   };
 
@@ -53,4 +50,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "SpotlightDownloader";
   };
-}
+})
