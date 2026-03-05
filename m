From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neothesia: modernize derivation
Date: Thu, 05 Mar 2026 15:43:49 +0000
Message-ID: <496921.patch.58be915c5563@nixpkgs.nixlore.dev>
In-Reply-To: <496921@nixpkgs.nixlore.dev>
References: <496921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496921/commits/58be915c55630836d3a15053982178268c0b6d1d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neothesia/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 31e79e2fbc1a..3d4656723b89 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -14,20 +14,16 @@
   libxcursor,
   libx11,
 }:
-let
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "neothesia";
   version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "PolyMeilex";
     repo = "Neothesia";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qYwBSye6RYClSlWmHwuy/rxq9w5932tR33Z+o2S1l8k=";
   };
-in
-rustPlatform.buildRustPackage {
-  pname = "neothesia";
-
-  inherit src version;
 
   buildInputs = [
     ffmpeg_7
@@ -74,4 +70,4 @@ rustPlatform.buildRustPackage {
       lib.maintainers.naxdy
     ];
   };
-}
+})
