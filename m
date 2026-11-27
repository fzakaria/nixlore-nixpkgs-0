From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-tui: use finalAttrs
Date: Fri, 27 Nov 2026 16:19:47 +0000
Message-ID: <594249.patch.50b9092fcac5@nixpkgs.nixlore.dev>
In-Reply-To: <594249@nixpkgs.nixlore.dev>
References: <594249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594249/commits/50b9092fcac500ba20293e365103182a2e9c2a43
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steam-tui/package.nix b/pkgs/by-name/st/steam-tui/package.nix
index 2c8001940704..0e16386bd05f 100644
--- a/pkgs/by-name/st/steam-tui/package.nix
+++ b/pkgs/by-name/st/steam-tui/package.nix
@@ -11,14 +11,14 @@
   wine,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "steam-tui";
   version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "dmadisetti";
     repo = "steam-tui";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-3vBIpPIsh+7PjTuNNqp7e/pdciOYnzuGkjb/Eks6QJw=";
   };
 
@@ -56,4 +56,4 @@ rustPlatform.buildRustPackage rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "steam-tui";
   };
-}
+})
