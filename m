From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] solana-cli: remove redundant strictDeps, use finalAttrs
Date: Thu, 08 Oct 2026 13:38:17 +0000
Message-ID: <571730.patch.718c406487bf@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/718c406487bf6d991db2907860acf3d3051c9548
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solana-cli/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/solana-cli/package.nix b/pkgs/by-name/so/solana-cli/package.nix
index 7a76280783b9..c298a02013f3 100644
--- a/pkgs/by-name/so/solana-cli/package.nix
+++ b/pkgs/by-name/so/solana-cli/package.nix
@@ -36,20 +36,19 @@ let
   version = "4.0.3";
   hash = "sha256-lbkuywAuLeTIoe/5zbKmxCbnNcEx96BiX6ftNJHutZE=";
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solana-cli";
   inherit version;
 
   src = fetchFromGitHub {
     owner = "anza-xyz";
     repo = "agave";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     inherit hash;
   };
 
   cargoHash = "sha256-lQl8q0xMpXOmUirqL3Eyb4JcmYGSZK6pPMxQHOav9Zk=";
 
-  strictDeps = true;
   cargoBuildFlags = map (n: "--bin=${n}") solanaPkgs;
 
   env = {
@@ -124,4 +123,4 @@ rustPlatform.buildRustPackage rec {
   };
 
   passthru.updateScript = nix-update-script { };
-}
+})
