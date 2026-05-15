From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spades: simplify the fetchpatch2 call
Date: Fri, 15 May 2026 06:57:24 +0000
Message-ID: <520341.patch.8ff60c275dbd@nixpkgs.nixlore.dev>
In-Reply-To: <520341@nixpkgs.nixlore.dev>
References: <520341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520341/commits/8ff60c275dbd19f5e66b458eb310c4ad17899ca3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom <github@thunze.de>
---
 pkgs/by-name/sp/spades/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
index c79115d4ad49..3e48963fcc00 100644
--- a/pkgs/by-name/sp/spades/package.nix
+++ b/pkgs/by-name/sp/spades/package.nix
@@ -25,8 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Add missing <cstdint> for uint{8,64}_t to fix build with gcc 15.
     (fetchpatch2 {
       url = "https://github.com/ablab/spades/commit/10b6af96ead72fdb19e8e524aa24bdcff9986e76.patch?full_index=1";
-      stripLen = 2;
-      extraPrefix = "";
+      relative = "src";
       hash = "sha256-yAQVqE6DwPe+GZ4VR1cGytaO8NmHz6TUG7EdtbxIuTU=";
     })
   ];
