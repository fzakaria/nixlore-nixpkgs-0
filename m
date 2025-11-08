From: "RienkMarsman" <rienk.marsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dioxus-cli: 0.6.3 -> 0.7.1
Date: Sat, 08 Nov 2025 14:31:58 +0000
Message-ID: <459768.patch.eda9b3010f6f@nixpkgs.nixlore.dev>
In-Reply-To: <459768@nixpkgs.nixlore.dev>
References: <459768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459768/commits/eda9b3010f6f9e4b504dad0cdfd0658c9c6363d8
X-GitHub-Login: RienkMarsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove patch for wasm-opt target dir (fixed upstream)
- Remove 'optimizations' build feature (no longer exists)
- Remove postPatch for wasm-opt-sys (no longer needed)
- Skip test_harnesses::run_harness test (requires external directory)
---
 pkgs/by-name/di/dioxus-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index e0cb2e48786f..57629168970a 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -11,7 +11,6 @@
   testers,
   dioxus-cli,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "dioxus-cli";
   version = "0.7.1";
@@ -40,6 +39,8 @@ rustPlatform.buildRustPackage rec {
     # requires network access
     "--skip=serve::proxy::test"
     "--skip=wasm_bindgen::test"
+    # requires cli-harnesses directory
+    "--skip=test_harnesses::run_harness"
   ];
 
   passthru = {
