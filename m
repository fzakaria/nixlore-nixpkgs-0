From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anubis: 1.27.0 -> 1.28.1
Date: Sat, 10 Oct 2026 01:47:38 +0000
Message-ID: <572314.patch.bc820d443c9f@nixpkgs.nixlore.dev>
In-Reply-To: <572314@nixpkgs.nixlore.dev>
References: <572314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572314/commits/bc820d443c9fb5626f9880b544b30527355647de
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/TecharoHQ/anubis/releases/tag/v1.28.1
Diff: https://github.com/TecharoHQ/anubis/compare/v1.27.0...v1.28.1
---
 pkgs/by-name/an/anubis/package.nix | 40 +++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 5dd62867961f..b6f02b3449ec 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -5,31 +5,40 @@
   fetchNpmDeps,
   nixosTests,
   stdenv,
+  rustPlatform,
   npmHooks,
   nodejs,
   esbuild,
   brotli,
   zstd,
+  cargo,
+  bashInteractive,
+  llvmPackages,
   nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "anubis";
-  version = "1.27.0";
+  version = "1.28.1";
 
   src = fetchFromGitHub {
     owner = "TecharoHQ";
     repo = "anubis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YFjUgePFDH6OvlLNEF2F55Z5lr4lw5vXXXSnEySQDRk=";
+    hash = "sha256-iB0DRagqPZfjmAYkmyf8HpRSz2oVUsJB5DXc9gBdHUM=";
   };
 
-  vendorHash = "sha256-5eHlR1zMogegkCO9yCU0kZcNQhTdDha0WhUPeR5eep8=";
+  vendorHash = "sha256-7TYCWky6ybc5iyNsLpY3XorwACs/9qMRq+oP5v9sW1I=";
 
   npmDeps = fetchNpmDeps {
     name = "anubis-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-DDql6lIZdqv59wl7oJSY6SrXe+EYpy6aaRqOGukunm8=";
+    hash = "sha256-HELLfMRf8JniTGqTLWz5WreRx3uWOQ7Jak2Sy99JQjM=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-T0lZQyAJLFKrR2kQ2i/WHN15APlEwQ3jBP1w/GUYmuA=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +48,11 @@ buildGoModule (finalAttrs: {
 
     nodejs
     npmHooks.npmConfigHook
+
+    rustPlatform.cargoSetupHook
+    cargo
+    bashInteractive
+    llvmPackages.lld
   ];
 
   subPackages = [ "cmd/anubis" ];
@@ -50,18 +64,18 @@ buildGoModule (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ "-extldflags=-static" ];
 
-  prePatch = ''
-    # we must forcefully disable the hook when creating the go vendor archive
-    if [[ $name =~ go-modules ]]; then
-      npmConfigHook() { true; }
-    fi
-  '';
+  overrideModAttrs = oa: {
+    nativeBuildInputs = lib.subtractLists [
+      npmHooks.npmConfigHook
+      rustPlatform.cargoSetupHook
+    ] oa.nativeBuildInputs;
+  };
 
   postPatch = ''
     patchShebangs \
+      ./wasm/scripts/build_*.sh \
       ./web/build.sh \
-      ./lib/challenge/preact/build.sh \
-      ./lib/challenge/proofofwork/build.sh
+      ./lib/challenge/*/build.sh
   '';
 
   preBuild = ''
@@ -70,6 +84,8 @@ buildGoModule (finalAttrs: {
       # https://github.com/TecharoHQ/anubis/blob/main/xess/build.sh
       npx postcss ./xess/xess.css -o xess/xess.min.css
       go generate ./...
+      ./wasm/scripts/build_wasm.sh
+      ./wasm/scripts/build_wasm2js.sh
       ./web/build.sh
     fi
   '';
