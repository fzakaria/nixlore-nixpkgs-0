From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap: 0.6.2 -> 0.6.3
Date: Wed, 17 Jun 2026 10:23:20 +0000
Message-ID: <532609.patch.a96a272fdf75@nixpkgs.nixlore.dev>
In-Reply-To: <532609@nixpkgs.nixlore.dev>
References: <532609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532609/commits/a96a272fdf75e6b53d403299a4ec44449b7724b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 729d1b4bfb92d70105520ebe7adba5ae49f30441)
---
 pkgs/by-name/ll/lldap/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index eb1130240e25..36b8a001853b 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
   rustPlatform,
   rustc,
-  wasm-bindgen-cli_0_2_100,
+  wasm-bindgen-cli_0_2_120,
   wasm-pack,
   which,
   runCommand,
@@ -16,16 +16,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lldap";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "lldap";
     repo = "lldap";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UBQWOrHika8X24tYdFfY8ETPh9zvI7/HV5j4aK8Uq+Y=";
+    hash = "sha256-EafYBCorK5t8ZLoXTjqLg+Q6GDRZjalpRqSoVySdpOk=";
   };
 
-  cargoHash = "sha256-SO7+HiiXNB/KF3fjzSMeiTPjRQq/unEfsnplx4kZv9c=";
+  cargoHash = "sha256-GhSoPDMsWRuW6SYS/QTPgsA7fBFup5C5+DBqnlFqwlQ=";
   ## workaround for overrideAttrs on buildRustPackage
   ## see https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/3
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -61,7 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       pname = finalAttrs.pname + "-frontend";
       nativeBuildInputs = [
         wasm-pack
-        wasm-bindgen-cli_0_2_100
+        wasm-bindgen-cli_0_2_120
         binaryen
         which
         rustc
