From: "PixelSergey" <sergey.ichtchenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meow: 2.1.4 -> 2.1.5
Date: Sat, 16 Aug 2025 23:41:03 +0000
Message-ID: <434336.patch.c8950b0ba81f@nixpkgs.nixlore.dev>
In-Reply-To: <434336@nixpkgs.nixlore.dev>
References: <434336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434336/commits/c8950b0ba81fb75079d85fb2c2938f5d51cd9fc5
X-GitHub-Login: PixelSergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meow/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meow/package.nix b/pkgs/by-name/me/meow/package.nix
index 7a30edfcbde3..43f3b158b6d9 100644
--- a/pkgs/by-name/me/meow/package.nix
+++ b/pkgs/by-name/me/meow/package.nix
@@ -1,26 +1,28 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchCrate,
   rustPlatform,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "meow";
-  version = "2.1.4";
+  version = "2.1.5";
 
-  src = fetchFromGitHub {
-    owner = "PixelSergey";
-    repo = "meow";
-    rev = "v${version}";
-    hash = "sha256-iskpT0CU/cGp+8myWaVmdw/uC0VoP8Sv+qbjpDDKS3o=";
+  src = fetchCrate {
+    inherit version;
+    crateName = "${pname}-cli";
+    sha256 = "sha256-6tf4/KRZj+1zlxnNgz3kw/HYR2QKg0kEwu+TbKah3e8=";
   };
 
-  cargoHash = "sha256-c+Nz3PH5a5CAG4HaIEz7U+b4rp6sgAuo+/uRL70/Tbs=";
+  cargoHash = "sha256-Z3qAeIAiLJEHsqlDLvQXzX287dZSLhPg2V6clfI0Egs=";
 
   postInstall = ''
     mv $out/bin/meow-cli $out/bin/meow
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Print ASCII cats to your terminal";
     homepage = "https://github.com/PixelSergey/meow";
