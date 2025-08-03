From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] re-isearch: Disable enableParallelBuilding again
Date: Sun, 03 Aug 2025 17:40:16 +0000
Message-ID: <430702.patch.f3da09dfef69@nixpkgs.nixlore.dev>
In-Reply-To: <430702@nixpkgs.nixlore.dev>
References: <430702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430702/commits/f3da09dfef69b458fae8d4004d34d3c600cc7edb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do so explicitly, and add a note about why.
---
 pkgs/by-name/re/re-isearch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index 6e3c26db8d30..23326ab144a4 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation {
     )
   '';
 
-  enableParallelBuilding = true;
+  # Handwritten Makefiles, doesn't properly ensure that libraries are built before they're used in linking
+  # ld: cannot find -libUtils: No such file or directory
+  # ld: cannot find -libLocal: No such file or directory
+  enableParallelBuilding = false;
 
   installPhase = ''
     runHook preInstall
