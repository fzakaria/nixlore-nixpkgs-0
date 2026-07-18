From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.0-beta.9 -> 1.0.0-beta.10
Date: Sat, 18 Jul 2026 10:56:48 +0000
Message-ID: <543195.patch.f9023b3aea89@nixpkgs.nixlore.dev>
In-Reply-To: <543195@nixpkgs.nixlore.dev>
References: <543195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543195/commits/f9023b3aea897f0cac2807523440fc4a41f8a8b4
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rustfs/rustfs/compare/1.0.0-beta.9...1.0.0-beta.10
---
 pkgs/by-name/ru/rustfs/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index bd1f974cf4f6..af8a4991e755 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -15,7 +15,7 @@
 let
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.13";
+    version = "0.1.16";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -23,7 +23,7 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-pxpT3kV30qA+Ob/RWi11rsapGyNc6h1EN79fcPi1e1E=";
+      hash = "sha256-WZ1vROBZJltcaXdwIuTsRmOY2iZxIoi7yW8lapZcaHo=";
     };
 
     pnpmDeps = fetchPnpmDeps {
@@ -51,14 +51,14 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rustfs";
-  version = "1.0.0-beta.9";
+  version = "1.0.0-beta.10";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = version;
-    hash = "sha256-aNbicnNHaJn05k5EffgPEURf/Uj2A8PjOHiH2UGPz4M=";
+    hash = "sha256-lBkfaTH36MhWHk39Ie2uQqcU+yf76uImPdV91C8kWV8=";
   };
 
   postPatch = ''
@@ -66,7 +66,7 @@ rustPlatform.buildRustPackage rec {
     cp -rL ${console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-abbsElP4dSSZnL4UfQEoHUtiEW8B/p6Y81UA7EbqbD4=";
+  cargoHash = "sha256-PMgC4+/n/UOpBa5oiZ1F17oht5YmN1RzoFIA0qE+h6M=";
 
   nativeBuildInputs = [
     protobuf
@@ -84,10 +84,11 @@ rustPlatform.buildRustPackage rec {
   cargoTestFlags = "-p rustfs";
 
   checkFlags = [
-    # failing since 1.0.0-beta.9, seem like upstream issues
+    # require real disks
     "--skip=app::capacity_dirty_scope_test"
     "--skip=app::delete_objects_stat_gating_test"
     "--skip=app::put_prelookup_gating_test"
+    # non-deterministically panics
     "--skip=two_embedded_servers_isolate_auth_and_data_planes"
   ];
 
