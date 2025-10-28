From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termonad: inherit form `haskellPackages.termond` and not an env
Date: Tue, 28 Oct 2025 19:19:00 +0000
Message-ID: <456539.patch.bf960d67f645@nixpkgs.nixlore.dev>
In-Reply-To: <456539@nixpkgs.nixlore.dev>
References: <456539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456539/commits/bf960d67f6459441b86fecd2793e0e3a0a6f9c1f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes it so version and name can still eval if package is marked broken
---
 pkgs/by-name/te/termonad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termonad/package.nix b/pkgs/by-name/te/termonad/package.nix
index 482ab2d3c4f2..54059a34a4f0 100644
--- a/pkgs/by-name/te/termonad/package.nix
+++ b/pkgs/by-name/te/termonad/package.nix
@@ -11,7 +11,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "termonad-with-packages";
-  inherit (termonadEnv) version;
+  inherit (haskellPackages.termonad) version;
 
   nativeBuildInputs = [ makeWrapper ];
 
