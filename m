From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wasm-bindgen-cli: enable __structuredAttrs
Date: Wed, 13 May 2026 23:43:16 +0000
Message-ID: <519952.patch.4322b22aa2d7@nixpkgs.nixlore.dev>
In-Reply-To: <519952@nixpkgs.nixlore.dev>
References: <519952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519952/commits/4322b22aa2d753f638817fd4678a011f6fe187c5
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/wasm-bindgen-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/wasm-bindgen-cli/default.nix b/pkgs/build-support/wasm-bindgen-cli/default.nix
index c4688dfec76e..9941a7215d1b 100644
--- a/pkgs/build-support/wasm-bindgen-cli/default.nix
+++ b/pkgs/build-support/wasm-bindgen-cli/default.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage {
 
   inherit version src cargoDeps;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
