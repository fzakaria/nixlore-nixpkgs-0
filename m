From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/68] erigon: refactor
Date: Fri, 06 Feb 2026 21:29:50 +0000
Message-ID: <487760.patch.f55f0a55c0ad@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/f55f0a55c0ad12b854a4031e96a7e1c22a9112d4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/er/erigon/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/er/erigon/package.nix b/pkgs/by-name/er/erigon/package.nix
index 1fa71cb0d581..36ad69665e2a 100644
--- a/pkgs/by-name/er/erigon/package.nix
+++ b/pkgs/by-name/er/erigon/package.nix
@@ -6,17 +6,14 @@
   versionCheckHook,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "erigon";
   version = "3.3.7";
-in
-buildGoModule {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "erigontech";
     repo = "erigon";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-pvwZ71/68jrRqTIPQdmlhJ/BLFhsNjmtcVfiqIC274c=";
     fetchSubmodules = true;
   };
@@ -66,4 +63,4 @@ buildGoModule {
       pmw
     ];
   };
-}
+})
