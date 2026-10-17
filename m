From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallet-engine: fix dylib install name on darwin
Date: Sat, 17 Oct 2026 17:52:58 +0000
Message-ID: <575339.patch.3119d333bd25@nixpkgs.nixlore.dev>
In-Reply-To: <575339@nixpkgs.nixlore.dev>
References: <575339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575339/commits/3119d333bd25a4e3d06bc09f57917fff23247261
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallet-engine/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/wallet-engine/package.nix b/pkgs/by-name/wa/wallet-engine/package.nix
index 431e746beefd..79102c6c129d 100644
--- a/pkgs/by-name/wa/wallet-engine/package.nix
+++ b/pkgs/by-name/wa/wallet-engine/package.nix
@@ -5,6 +5,7 @@
   buildPackages,
   fetchFromGitHub,
   fetchpatch2,
+  fixDarwinDylibNames,
   nix-update-script,
 }:
 
@@ -29,6 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-b9LErZRUgVa/bHjmbN3ltW8vUoF9UhCjMAfFPSbpzbY=";
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
     bindgen-cpp = buildPackages.rustPlatform.buildRustPackage {
