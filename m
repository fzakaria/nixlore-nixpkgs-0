From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasm-tools: drop workaround that's no longer required
Date: Mon, 15 Jun 2026 16:53:32 +0000
Message-ID: <532022.patch.68d113104a25@nixpkgs.nixlore.dev>
In-Reply-To: <532022@nixpkgs.nixlore.dev>
References: <532022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532022/commits/68d113104a25859fae19881c5866f9b530113ec6
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-tools/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
index 976cba3491d6..6772620dc80a 100644
--- a/pkgs/by-name/wa/wasm-tools/package.nix
+++ b/pkgs/by-name/wa/wasm-tools/package.nix
@@ -28,13 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--workspace"
     "--exclude"
     "wit-dylib"
-  ]
-  ++
-    # Due to https://github.com/bytecodealliance/wasm-tools/issues/1820
-    [
-      "--"
-      "--test-threads=1"
-    ];
+  ];
 
   meta = {
     description = "Low level tooling for WebAssembly in Rust";
