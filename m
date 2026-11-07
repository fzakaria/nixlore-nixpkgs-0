From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galerio: fix build by adding system libs
Date: Sat, 07 Nov 2026 04:06:06 +0000
Message-ID: <584262.patch.61c48bc6d8d6@nixpkgs.nixlore.dev>
In-Reply-To: <584262@nixpkgs.nixlore.dev>
References: <584262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584262/commits/61c48bc6d8d6a0821f18ddc334cb6b3a9f88ee42
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ga/galerio/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ga/galerio/package.nix b/pkgs/by-name/ga/galerio/package.nix
index f7f77f8cb639..470dff774551 100644
--- a/pkgs/by-name/ga/galerio/package.nix
+++ b/pkgs/by-name/ga/galerio/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-jXUAjK/fqBaXaehcbFZU02w9/MTHluqKjtWGoAJa7ks=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   meta = {
     description = "Simple generator for self-contained HTML flexbox galleries";
     homepage = "https://github.com/dbrgn/galerio";
