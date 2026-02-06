From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/68] modprobed-db: refactor
Date: Fri, 06 Feb 2026 21:30:07 +0000
Message-ID: <487760.patch.28961506a39d@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/28961506a39d4d07fdb65a12b045155a6f9244d7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/mo/modprobed-db/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
index 12a799ff276b..f3252ccde446 100644
--- a/pkgs/by-name/mo/modprobed-db/package.nix
+++ b/pkgs/by-name/mo/modprobed-db/package.nix
@@ -8,17 +8,15 @@
   bash,
   installShellFiles,
 }:
-let
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "modprobed-db";
   version = "2.48";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "modprobed-db";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-rMkPBRg0QluMmSCAWSvET7rS/A2aUL6H31KKoZ6NTEs=";
   };
 
@@ -55,4 +53,4 @@ stdenv.mkDerivation {
     mainProgram = "modprobed-db";
     platforms = lib.platforms.linux;
   };
-}
+})
