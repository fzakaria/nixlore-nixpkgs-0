From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] function-runner: 9.0.0 -> 9.1.2
Date: Wed, 06 May 2026 17:49:34 +0000
Message-ID: <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
In-Reply-To: <517386@nixpkgs.nixlore.dev>
References: <517386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517386/commits/5a6945caae15a065fdf0bc207dc7ac1e431c3596
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Shopify/function-runner/compare/v9.0.0...v9.1.2

Changelogs:

- https://github.com/Shopify/function-runner/releases/tag/v9.1.0
- https://github.com/Shopify/function-runner/releases/tag/v9.1.1
- https://github.com/Shopify/function-runner/releases/tag/v9.1.2
---
 pkgs/by-name/fu/function-runner/package.nix | 36 +++++++++++++++++----
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
index 291b843ee5cc..76e0fbeea0c9 100644
--- a/pkgs/by-name/fu/function-runner/package.nix
+++ b/pkgs/by-name/fu/function-runner/package.nix
@@ -1,27 +1,51 @@
 {
   lib,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
   rustPlatform,
+  pkg-config,
+  openssl,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "function-runner";
-  version = "9.0.0";
+  version = "9.1.2";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "function-runner";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-xzajHtFs7cp7D1ZdG3jBFbjheTSgWR/Vz4fkew3iAkc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KvReKvmF3i4zlfM8uj3KHamjfudcrhqrKGfK8O5tMpE=";
   };
 
-  cargoHash = "sha256-fRLBKHsb+y2uyqWejRBmJm+t5CAkL9ScQl6iVCksahU=";
+  cargoHash = "sha256-gnEps/o+C8UpukO1oRF4qlhNsoAmyUmxMKGAgSykNY0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  # Failed to download trampoline: error sending request for url
+  checkFlags = map (t: "--skip=${t}") [
+    "engine::tests::test_wasm_api_v1_function"
+    "tests::run_wasm_api_v1_function"
+    "tests::run_wasm_api_v2_function"
+  ];
 
   meta = {
     description = "CLI tool which allows you to run Wasm Functions intended for the Shopify Functions infrastructure";
-    mainProgram = "function-runner";
     homepage = "https://github.com/Shopify/function-runner";
+    changelog = "https://github.com/Shopify/function-runner/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nintron ];
+    maintainers = with lib.maintainers; [
+      nintron
+      kybe236
+    ];
+    mainProgram = "function-runner";
   };
 })
