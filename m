From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.15.0 -> 2.17.0
Date: Tue, 01 Dec 2026 13:14:18 +0000
Message-ID: <596099.patch.71081476c5d7@nixpkgs.nixlore.dev>
In-Reply-To: <596099@nixpkgs.nixlore.dev>
References: <596099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596099/commits/71081476c5d733977ce2a64e8d70e86d04399cac
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/clockworklabs/spacetimedb/compare/v2.15.0...v2.17.0
---
 pkgs/by-name/sp/spacetimedb/librusty_v8.nix | 8 ++++----
 pkgs/by-name/sp/spacetimedb/package.nix     | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/librusty_v8.nix b/pkgs/by-name/sp/spacetimedb/librusty_v8.nix
index 65e72c49d23e..7387baeb1740 100644
--- a/pkgs/by-name/sp/spacetimedb/librusty_v8.nix
+++ b/pkgs/by-name/sp/spacetimedb/librusty_v8.nix
@@ -2,10 +2,10 @@
 { fetchLibrustyV8 }:
 
 fetchLibrustyV8 {
-  version = "145.0.0";
+  version = "152.2.0";
   shas = {
-    x86_64-linux = "sha256-chV1PAx40UH3Ute5k3lLrgfhih39Rm3KqE+mTna6ysE=";
-    aarch64-linux = "sha256-4IivYskhUSsMLZY97+g23UtUYh4p5jk7CzhMbMyqXyY=";
-    aarch64-darwin = "sha256-yHa1eydVCrfYGgrZANbzgmmf25p7ui1VMas2A7BhG6k=";
+    x86_64-linux = "sha256-tmg+mvy3f72MssOs9F001SApqyFrMyUiyVF5wS8P7Tw=";
+    aarch64-linux = "sha256-xAGWu/GCUy5YP2W32vAZb9uzNU5vrFmzHQU5wg+THz0=";
+    aarch64-darwin = "sha256-pKVIREStS18Q3HvtFBI23Z2+q/IAbRRSDxm5NdTbQic=";
   };
 }
diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 7644fa986780..42dbf9362b80 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -19,20 +19,20 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.15.0";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C007eKzhLcVoLoYvPBzmFe42bKsDhBX8+OaQiwpQRpY=";
+    hash = "sha256-4kX7XAH9HQJLCig0XdiPg6lCPBMsvA4dOwSjOuWW6XA=";
   };
 
   cargoPatches = [
     ./update-git2.patch
   ];
 
-  cargoHash = "sha256-XUjTuLsbwf8p6xgtYruVzR1rzx+pFbjYVyutgpazuwA=";
+  cargoHash = "sha256-meG584VYLvoVYdHdTqg1sP/jYOiXtylmC4koCjuc0i8=";
 
   postPatch = ''
     substituteInPlace crates/cli/src/schema_extract/tests.rs \
