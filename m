From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/68] lite-xl: refactor
Date: Fri, 06 Feb 2026 21:30:03 +0000
Message-ID: <487760.patch.779b88f6e4a9@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/779b88f6e4a90212569dd5d2c6af5ada3c572627
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/lite-xl/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
index 50b639093b53..0b33de1c3843 100644
--- a/pkgs/by-name/li/lite-xl/package.nix
+++ b/pkgs/by-name/li/lite-xl/package.nix
@@ -11,17 +11,15 @@
   sdl3,
   stdenv,
 }:
-let
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "lite-xl";
   version = "2.1.8";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "lite-xl";
     repo = "lite-xl";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-9JpD7f5vOGhLW8dBjjYUI5PSaz/XWW5sIOZCAbKhxtE=";
   };
 
@@ -60,4 +58,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "lite-xl";
   };
-}
+})
