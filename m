From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/68] gptcommit: refactor
Date: Fri, 06 Feb 2026 21:29:57 +0000
Message-ID: <487760.patch.3c3b7c55fc51@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/3c3b7c55fc519e10bf5667d69809505f6b28e955
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gp/gptcommit/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gp/gptcommit/package.nix b/pkgs/by-name/gp/gptcommit/package.nix
index 3ecea36e2a37..9a923674f43b 100644
--- a/pkgs/by-name/gp/gptcommit/package.nix
+++ b/pkgs/by-name/gp/gptcommit/package.nix
@@ -8,17 +8,14 @@
   openssl,
 }:
 
-let
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gptcommit";
   version = "0.5.17";
-in
-rustPlatform.buildRustPackage {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "zurawiki";
     repo = "gptcommit";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-MB78QsJA90Au0bCUXfkcjnvfPagTPZwFhFVqxix+Clw=";
   };
 
@@ -43,4 +40,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ happysalada ];
     platforms = with lib.platforms; all;
   };
-}
+})
