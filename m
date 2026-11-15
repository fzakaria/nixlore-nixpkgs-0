From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: fix GO_LDSO environment variable
Date: Sun, 15 Nov 2026 05:41:51 +0000
Message-ID: <588476.patch.9877fab804cb@nixpkgs.nixlore.dev>
In-Reply-To: <588476@nixpkgs.nixlore.dev>
References: <588476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588476/commits/9877fab804cb755c71eda58a236f76c14730343e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NIX_CC_FOR_TARGET only applies when a compiler for targetPlatform is
included, which is rarely relevant here. Instead, test for NIX_CC.
This enables properly cross-compiling dynamically-loaded CGO-disabled
binaries (most commonly in the case of PIE).
---
 pkgs/build-support/go/module.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 3c029a3c739c..a0899ebf14bf 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -250,9 +250,11 @@ lib.extendMkDerivation {
             export GOPATH="$TMPDIR/go"
             export GOPROXY=off
             export GOSUMDB=off
-            if [ -f "$NIX_CC_FOR_TARGET/nix-support/dynamic-linker" ]; then
-              export GO_LDSO=$(cat $NIX_CC_FOR_TARGET/nix-support/dynamic-linker)
+
+            if [ -f "$NIX_CC/nix-support/dynamic-linker" ]; then
+              export GO_LDSO=$(cat $NIX_CC/nix-support/dynamic-linker)
             fi
+
             cd "$modRoot"
           ''
           + lib.optionalString (finalAttrs.vendorHash != null) ''
