From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wasm-bindgen-cli_0_2_92: remove
Date: Thu, 09 Oct 2025 13:21:55 +0000
Message-ID: <450285.patch.506fc845ba41@nixpkgs.nixlore.dev>
In-Reply-To: <450285@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285/commits/506fc845ba418d2a75b6b2d24f9a99d12340c3d6
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wa/wasm-bindgen-cli_0_2_92/package.nix    | 19 -------------------
 1 file changed, 19 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix
deleted file mode 100644
index 3d908a9501ff..000000000000
--- a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  buildWasmBindgenCli,
-  fetchCrate,
-  rustPlatform,
-}:
-
-buildWasmBindgenCli rec {
-  src = fetchCrate {
-    pname = "wasm-bindgen-cli";
-    version = "0.2.92";
-    hash = "sha256-1VwY8vQy7soKEgbki4LD+v259751kKxSxmo/gqE6yV0=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
-    inherit (src) pname version;
-    hash = "sha256-81vQkKubMWaX0M3KAwpYgMA1zUQuImFGvh5yTW+rIAs=";
-  };
-}
