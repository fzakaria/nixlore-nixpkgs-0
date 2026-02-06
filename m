From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/68] mdbook-yml-header: refactor
Date: Fri, 06 Feb 2026 21:30:04 +0000
Message-ID: <487760.patch.5a78dffdfa86@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/5a78dffdfa868e080d7f48feea0713cac12edf3a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/md/mdbook-yml-header/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-yml-header/package.nix b/pkgs/by-name/md/mdbook-yml-header/package.nix
index f19a6c00e9ae..02147f384b66 100644
--- a/pkgs/by-name/md/mdbook-yml-header/package.nix
+++ b/pkgs/by-name/md/mdbook-yml-header/package.nix
@@ -5,15 +5,12 @@
   nix-update-script,
 }:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-yml-header";
   version = "0.1.5";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchCrate {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-QlclxqH6cKo9QZyUBFCcujT9liTc8lmEheyjFKK7N58=";
   };
 
@@ -29,4 +26,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "mdbook-yml-header";
     maintainers = [ lib.maintainers.pinage404 ];
   };
-}
+})
