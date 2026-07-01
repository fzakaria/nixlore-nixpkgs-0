From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] buildRustCrate: use wasm-component-ld on wasip2
Date: Wed, 01 Jul 2026 13:50:48 +0000
Message-ID: <537438.patch.0be7de3ce292@nixpkgs.nixlore.dev>
In-Reply-To: <537438@nixpkgs.nixlore.dev>
References: <537438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537438/commits/0be7de3ce2927dd105a0e44bfeea0c76696c5632
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I don't understand what this code is even trying to
achieve. It's certainly breaking on wasip2, though. Be conservative and
make a narrow fix instead of trying to tear down Chesterton's fence.
---
 pkgs/build-support/rust/build-rust-crate/build-crate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 7cfd5f021e68..38726102a125 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -73,7 +73,7 @@ let
     lib.optional (stdenv.hostPlatform.linker == "lld" && rustc ? llvmPackages.lld) # Needed when building for targets that use lld. e.g. 'wasm32-unknown-unknown'
       "-C linker=${rustc.llvmPackages.lld}/bin/lld"
   ++ lib.optional (
-    stdenv.hasCC && stdenv.hostPlatform.linker != "lld"
+    stdenv.hasCC && stdenv.hostPlatform.linker != "lld" && stdenv.hostPlatform.linker != "wasm-component-ld"
   ) "-C linker=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
   rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
 
