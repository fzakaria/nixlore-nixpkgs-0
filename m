From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clippy: separateDebugInfo only when not using 32 bit buildPlatform
Date: Sun, 20 Sep 2026 18:31:03 +0000
Message-ID: <565303.patch.69b1bbcc1c52@nixpkgs.nixlore.dev>
In-Reply-To: <565303@nixpkgs.nixlore.dev>
References: <565303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565303/commits/69b1bbcc1c525d4a10b9b0d7b7d7b2fe2e0c48a4
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are issues with memory allocation on 32 bit buildPlatforms that are resolved by not using this option
---
 pkgs/development/compilers/rust/clippy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
index e5f1b3544f0b..b3a513a1fe23 100644
--- a/pkgs/development/compilers/rust/clippy.nix
+++ b/pkgs/development/compilers/rust/clippy.nix
@@ -9,7 +9,7 @@ rustPlatform.buildRustPackage {
   pname = "clippy";
   inherit (rustc) version src;
 
-  separateDebugInfo = true;
+  separateDebugInfo = !stdenv.buildPlatform.is32bit;
 
   # the rust source tarball already has all the dependencies vendored, no need to fetch them again
   cargoVendorDir = "vendor";
