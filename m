From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] b3sum: Use finalAttrs
Date: Wed, 25 Feb 2026 23:32:01 +0000
Message-ID: <494186.patch.c1b7477b5dee@nixpkgs.nixlore.dev>
In-Reply-To: <494186@nixpkgs.nixlore.dev>
References: <494186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494186/commits/c1b7477b5deea391e2e99f16ca3c66a6a1443899
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b3/b3sum/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/b3/b3sum/package.nix b/pkgs/by-name/b3/b3sum/package.nix
index 0a486ae3b6c8..1892f136599e 100644
--- a/pkgs/by-name/b3/b3sum/package.nix
+++ b/pkgs/by-name/b3/b3sum/package.nix
@@ -5,12 +5,12 @@
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "b3sum";
   version = "1.8.3";
 
   src = fetchCrate {
-    inherit version pname;
+    inherit (finalAttrs) version pname;
     hash = "sha256-mU2r5xbYf6A1RibWqhow/637YxybCFMT3UzYcUMjhdg=";
   };
 
@@ -33,6 +33,6 @@ rustPlatform.buildRustPackage rec {
       cc0
       asl20
     ];
-    changelog = "https://github.com/BLAKE3-team/BLAKE3/releases/tag/${version}";
+    changelog = "https://github.com/BLAKE3-team/BLAKE3/releases/tag/${finalAttrs.version}";
   };
-}
+})
