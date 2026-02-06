From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/68] wiseunpacker: refactor
Date: Fri, 06 Feb 2026 21:30:38 +0000
Message-ID: <487760.patch.62a66b0735db@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/62a66b0735dbd51c9a4ac2718d1bd25dd51782cf
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wi/wiseunpacker/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wi/wiseunpacker/package.nix b/pkgs/by-name/wi/wiseunpacker/package.nix
index ee414e6615b2..3a3aea1cd3df 100644
--- a/pkgs/by-name/wi/wiseunpacker/package.nix
+++ b/pkgs/by-name/wi/wiseunpacker/package.nix
@@ -4,17 +4,15 @@
   dotnetCorePackages,
   lib,
 }:
-let
-  version = "1.3.3";
+
+buildDotnetModule (finalAttrs: {
   pname = "WiseUnpacker";
-in
-buildDotnetModule {
-  inherit version pname;
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "mnadareski";
     repo = "WiseUnpacker";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-APbfo2D/p733AwNNByu5MvC9LA8WW4mAzq6t2w/YNrs=";
   };
 
@@ -38,4 +36,4 @@ buildDotnetModule {
     maintainers = [ lib.maintainers.gigahawk ];
     license = lib.licenses.mit;
   };
-}
+})
