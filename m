From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tuliprox: set update script
Date: Mon, 20 Oct 2025 13:04:28 +0000
Message-ID: <453861.patch.bc368b78db76@nixpkgs.nixlore.dev>
In-Reply-To: <453861@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861/commits/bc368b78db76244f4f396e6efd91b45d1046bf5a
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuliprox/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
index f90c504a1a31..2f24156ca3f8 100644
--- a/pkgs/by-name/tu/tuliprox/package.nix
+++ b/pkgs/by-name/tu/tuliprox/package.nix
@@ -12,6 +12,7 @@
   binaryen,
   dart-sass,
   nixosTests,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -67,7 +68,10 @@ rustPlatform.buildRustPackage rec {
     cp -rf resources/*.ts $out/resources
   '';
 
-  passthru.tests = { inherit (nixosTests) tuliprox; };
+  passthru = {
+    tests = { inherit (nixosTests) tuliprox; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Flexible IPTV playlist processor & proxy in Rust";
