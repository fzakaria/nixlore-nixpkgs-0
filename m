From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roughenough: fix build with system aws-lc
Date: Mon, 09 Nov 2026 23:37:44 +0000
Message-ID: <585779.patch.d4071b39875f@nixpkgs.nixlore.dev>
In-Reply-To: <585779@nixpkgs.nixlore.dev>
References: <585779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585779/commits/d4071b39875f81b94599b76a88b63e36b77c4f91
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roughenough/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ro/roughenough/package.nix b/pkgs/by-name/ro/roughenough/package.nix
index 73ee221ada29..bdecdb31bd55 100644
--- a/pkgs/by-name/ro/roughenough/package.nix
+++ b/pkgs/by-name/ro/roughenough/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
   rustPlatform,
 }:
 
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-DxIHrN8MamZ4zq0/cSC2F64cNGQqRoIMt2jZuImlHa4=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   postInstall = ''
     rm $out/bin/roughenough_integration_test $out/bin/roughenough_load_test
   '';
