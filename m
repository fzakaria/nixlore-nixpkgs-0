From: "Jhony Angulo" <leohjaf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just-lsp: 0.11.2 -> 0.13.0
Date: Tue, 01 Dec 2026 06:11:52 +0000
Message-ID: <595962.patch.2e782391ad60@nixpkgs.nixlore.dev>
In-Reply-To: <595962@nixpkgs.nixlore.dev>
References: <595962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595962/commits/2e782391ad60039c3e4778bb627afafd1df277e7
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just-lsp/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
index 55d249f9cd8d..b45c2a2bdd0c 100644
--- a/pkgs/by-name/ju/just-lsp/package.nix
+++ b/pkgs/by-name/ju/just-lsp/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "just-lsp";
-  version = "0.11.2";
+  version = "0.13.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "terror";
     repo = "just-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-tZTbDENMllnYxxbxp9kbPPidgyeyA10/e0Zo3ST9V6w=";
+    hash = "sha256-FkmFZI68q402ix5oL+wpQugIveeXV2cZLJrQTRV6T/0=";
   };
 
-  cargoHash = "sha256-Z8qbuHmXIhCf0+UWwFwlMSy1UzWPvPXLYCHagpUgRlU=";
+  cargoHash = "sha256-6WtVh37BPIIlDRjPQG8pLUm7nsIvTS8HHl2wrwB166M=";
+
+  # The release profile disables the debug_assert! that
+  # tree_walker::tests::find_unknown_kind expects to panic.
+  # Use Cargo's default test profile, as upstream CI does.
+  checkType = "debug";
 
   nativeInstallCheckInputs = [
     versionCheckHook
