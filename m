From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/44] i3lock: modernize derivation
Date: Wed, 18 Feb 2026 16:32:49 +0000
Message-ID: <491803.patch.8d89587ac3f3@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/8d89587ac3f324bb54bad9f9896b363e4db0a4eb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3lock/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/i3/i3lock/package.nix b/pkgs/by-name/i3/i3lock/package.nix
index bb523a8957d9..7410e50fb306 100644
--- a/pkgs/by-name/i3/i3lock/package.nix
+++ b/pkgs/by-name/i3/i3lock/package.nix
@@ -22,15 +22,15 @@ let
     xcbSupport = true;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "i3lock";
   version = "2.15";
 
   src = fetchFromGitHub {
     owner = "i3";
     repo = "i3lock";
-    rev = version;
-    sha256 = "sha256-OyV6GSLnNV3GUqrfs3OBnIaBvicH2PXgeY4acOk5dR4=";
+    tag = finalAttrs.version;
+    hash = "sha256-OyV6GSLnNV3GUqrfs3OBnIaBvicH2PXgeY4acOk5dR4=";
   };
 
   separateDebugInfo = true;
@@ -69,4 +69,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
   };
 
-}
+})
