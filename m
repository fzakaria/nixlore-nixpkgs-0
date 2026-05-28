From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zluda: add helper binaries and trace libraries
Date: Thu, 28 May 2026 16:50:23 +0000
Message-ID: <525256.patch.fee624def297@nixpkgs.nixlore.dev>
In-Reply-To: <525256@nixpkgs.nixlore.dev>
References: <525256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525256/commits/fee624def29702f1faec112dc1671d6bc91fc9d4
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zluda/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix
index 09097a6f828f..efa76f20b0cf 100644
--- a/pkgs/by-name/zl/zluda/package.nix
+++ b/pkgs/by-name/zl/zluda/package.nix
@@ -76,9 +76,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   preInstall = ''
-    mkdir -p $out/lib/
-    find target/release/ -maxdepth 1 -type l -name '*.so*' -exec \
+    mkdir -p $out/lib/trace $out/bin
+    cp target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release/zluda_precompile $out/bin
+    find target/release/ -maxdepth 1 -type l -name '*.so*' -or -name 'zluda_ld' -exec \
       cp --recursive --no-clobber --target-directory=$out/lib/ {} +
+    find target/release/trace -maxdepth 1 -type l -name '*.so*' -or -name 'zluda_ld' -exec \
+      cp --recursive --no-clobber --target-directory=$out/lib/trace {} +
   '';
 
   meta = {
