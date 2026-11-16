From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeekstd: enable structuredAttrs
Date: Mon, 16 Nov 2026 00:47:01 +0000
Message-ID: <588823.patch.79c5100244b8@nixpkgs.nixlore.dev>
In-Reply-To: <588823@nixpkgs.nixlore.dev>
References: <588823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588823/commits/79c5100244b8f52f7a83f50399c26595091528c1
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeekstd/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
index b6777ccda3a8..43f27624b545 100644
--- a/pkgs/by-name/ze/zeekstd/package.nix
+++ b/pkgs/by-name/ze/zeekstd/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeekstd";
   version = "0.4.6";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rorosen";
     repo = "zeekstd";
@@ -21,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-fyqgPFTEyuEj+FZlIwqgfseefbCmAlxzUkoV+QU5S+s=";
-  cargoBuildFlags = [ "--package zeekstd_cli" ];
+  cargoBuildFlags = [ "--package=zeekstd_cli" ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zstd ];
