From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.sourcery.sourcery: 1.37.0 -> 1.43.0, make sources different per platform
Date: Wed, 28 Jan 2026 12:33:33 +0000
Message-ID: <484714.patch.f343fcf6ebd8@nixpkgs.nixlore.dev>
In-Reply-To: <484714@nixpkgs.nixlore.dev>
References: <484714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484714/commits/f343fcf6ebd8fd7f467d1b991cb0a2e2f7a2d16e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/sourcery.sourcery/default.nix  | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix b/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
index 93a8d164f8c5..dba6740771e6 100644
--- a/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sourcery.sourcery/default.nix
@@ -6,13 +6,31 @@
   zlib,
 }:
 
-vscode-utils.buildVscodeMarketplaceExtension {
+let
+  inherit (stdenv.hostPlatform) system;
+in
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
+  passthru.platformTable = {
+    "x86_64-linux" = {
+      arch = "linux-x64";
+      hash = "sha256-Oz4Buraof4yXIxGeKXIsDkvEQQ0Gzf/b5mdses1nHlo=";
+    };
+    "x86_64-darwin" = {
+      arch = "darwin-x64";
+      hash = "sha256-Iqe4KZXQHenKAypXK/qzG2BCXbk2cZ0i/0xhWhlfQxo=";
+    };
+    "aarch64-darwin" = {
+      arch = "darwin-arm64";
+      hash = "sha256-vMDB5zmdBNt3R5AkeuCYhxzW/rSGwM+wtU5K4v3ZU/U=";
+    };
+  };
+
   mktplcRef = {
     name = "sourcery";
     publisher = "sourcery";
-    version = "1.37.0";
-    hash = "sha256-ovCxcr1m3GmRu45hr5DG781xkQdANbQYLvV2gFhG4eQ=";
-  };
+    version = "1.43.0";
+  }
+  // finalAttrs.passthru.platformTable.${system} or (throw "Unsupported platform ${system}");
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
@@ -28,9 +46,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     homepage = "https://github.com/sourcery-ai/sourcery-vscode";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
+    platforms = lib.attrNames finalAttrs.passthru.platformTable;
   };
-}
+})
