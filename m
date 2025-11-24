From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] wasm-text-gen: add updateScript
Date: Mon, 24 Nov 2025 23:39:28 +0000
Message-ID: <464747.patch.d5b606bac836@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/d5b606bac836b9d5cbe49c1e3a3c1828f235f5ce
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-text-gen/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/wasm-text-gen/package.nix b/pkgs/by-name/wa/wasm-text-gen/package.nix
index 2c93576c9986..f61d314f3c74 100644
--- a/pkgs/by-name/wa/wasm-text-gen/package.nix
+++ b/pkgs/by-name/wa/wasm-text-gen/package.nix
@@ -8,6 +8,7 @@
   nodejs,
   makeBinaryWrapper,
   gcc,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wasm-text-gen";
@@ -58,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Toolbox for WebAssembly";
     homepage = "https://webassembly.js.org";
