From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-server: use finalAttrs
Date: Fri, 27 Nov 2026 16:48:45 +0000
Message-ID: <594258.patch.6a6bac82de6c@nixpkgs.nixlore.dev>
In-Reply-To: <594258@nixpkgs.nixlore.dev>
References: <594258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594258/commits/6a6bac82de6c4eef9421118cb7b1efd0e5be47c6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index d92a7c23abee..946e5d383f67 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -11,14 +11,14 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sonic-server";
   version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "valeriansaliou";
     repo = "sonic";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nC0PoqaXRtQ59a9rnbP2cMrBtRxTsNTln+ljRyI3Lms=";
   };
 
@@ -62,10 +62,10 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Fast, lightweight and schema-less search backend";
     homepage = "https://github.com/valeriansaliou/sonic";
-    changelog = "https://github.com/valeriansaliou/sonic/releases/tag/v${version}";
+    changelog = "https://github.com/valeriansaliou/sonic/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
     mainProgram = "sonic";
     maintainers = with lib.maintainers; [ anthonyroussel ];
   };
-}
+})
