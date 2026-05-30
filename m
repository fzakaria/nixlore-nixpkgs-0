From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lnx: switch to finalAttrs
Date: Sat, 30 May 2026 10:58:02 +0000
Message-ID: <525914.patch.e93a273b1a60@nixpkgs.nixlore.dev>
In-Reply-To: <525914@nixpkgs.nixlore.dev>
References: <525914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525914/commits/e93a273b1a60cf9a9926fce6a7ec8a4178c8f578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69eecf184667d11d69fe0abefeb53028c4f6b098)
---
 pkgs/by-name/ln/lnx/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ln/lnx/package.nix b/pkgs/by-name/ln/lnx/package.nix
index 3bad721f2788..095c3b0fe60b 100644
--- a/pkgs/by-name/ln/lnx/package.nix
+++ b/pkgs/by-name/ln/lnx/package.nix
@@ -6,17 +6,15 @@
 
 # unstable was chosen because of an added Cargo.lock
 # revert to stable for the version after 0.9.0
-let
-  version = "unstable-2022-06-25";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lnx";
-  inherit version;
+  version = "unstable-2022-06-25";
+  
   src = fetchFromGitHub {
     owner = "lnx-search";
     repo = "lnx";
     rev = "2cb80f344c558bfe37f21ccfb83265bf351419d9";
-    sha256 = "sha256-iwoZ6xRzEDArmhWYxIrbIXRTQjOizyTsXCvMdnUrs2g=";
+    hash = "sha256-iwoZ6xRzEDArmhWYxIrbIXRTQjOizyTsXCvMdnUrs2g=";
   };
 
   cargoHash = "sha256-9fro1Dx7P+P9NTsg0gtMfr0s4TEpkZA31EFAnObiNFo=";
@@ -28,4 +26,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ happysalada ];
     platforms = lib.platforms.unix;
   };
-}
+})
