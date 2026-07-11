From: "kenis" <1836362346@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: add x86_64-darwin support
Date: Sat, 11 Jul 2026 12:38:39 +0000
Message-ID: <540738.patch.31a0c5721a2c@nixpkgs.nixlore.dev>
In-Reply-To: <540738@nixpkgs.nixlore.dev>
References: <540738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540738/commits/31a0c5721a2c8d43f860b6d639bc6260288f2c68
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a release-26.05-only follow-up to #540704. x86_64-darwin is unsupported on master after #535511, but release-26.05 still supports it.

Not-cherry-picked-because: x86_64-darwin is intentionally unsupported on master after #535511, but release-26.05 still supports it.
---
 pkgs/by-name/op/opencode-desktop/package.nix | 2 +-
 pkgs/by-name/op/opencode/package.nix         | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 87b15e49ed0d..231b57004859 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -143,7 +143,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ''
       (lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
         mkdir -p $out/Applications $out/bin
-        mv packages/desktop/dist/mac-*/OpenCode.app "$out/Applications/OpenCode.app"
+        mv packages/desktop/dist/mac*/OpenCode.app "$out/Applications/OpenCode.app"
         ln -s "$out/Applications/OpenCode.app/Contents/MacOS/OpenCode" $out/bin/OpenCode
       '')
       (lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index aedd00947a71..2876eacc4524 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -187,6 +187,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
       "aarch64-darwin"
+      "x86_64-darwin"
     ];
     mainProgram = "opencode";
   };
