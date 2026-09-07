From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sub-batch: 1.0.1 -> 2.0.2
Date: Mon, 07 Sep 2026 07:32:34 +0000
Message-ID: <560792.patch.aed87e556cc0@nixpkgs.nixlore.dev>
In-Reply-To: <560792@nixpkgs.nixlore.dev>
References: <560792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560792/commits/aed87e556cc0717f42c0c4f1cddb269364bf2beb
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `checkFlags` to skip tests that require `alass` & `alass-cli`
which is not currently in nixpkgs
Added `versionCheckHook`
Added `changelog` (https://github.com/kl/sub-batch/blob/v2.0.2/CHANGELOG) to `meta`
---
 pkgs/by-name/su/sub-batch/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/sub-batch/package.nix b/pkgs/by-name/su/sub-batch/package.nix
index 1a4f80d3551e..029201c81d2b 100644
--- a/pkgs/by-name/su/sub-batch/package.nix
+++ b/pkgs/by-name/su/sub-batch/package.nix
@@ -3,26 +3,40 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sub-batch";
-  version = "1.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "kl";
     repo = "sub-batch";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-TOcK+l65iKON1kgBE4DYV/BXACnvqPCshavnVdpnGH4=";
+    sha256 = "sha256-L8Nw2HavLxwbJZ8WzrtJKZxfP77HCsVef9WrdhbdpqQ=";
   };
 
-  cargoHash = "sha256-eT4u/IHj+yqeLQZ7E4cWAJFMT503zHq7HYyIhsoaj6s=";
+  cargoHash = "sha256-sqXVlihZWEIP/Ea0kEtoyaLct9v0pWRq0imf+6cH8TM=";
+
+  checkFlags = [
+    # requires alass-cli / alass which is not packaged in nixpkgs
+    "--skip=can_run_alass_on_sub_file"
+    "--skip=can_show_confirm_without_panicking"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Match and rename subtitle files to video files and perform other batch operations on subtitle files";
+    changelog = "https://github.com/kl/sub-batch/blob/v${finalAttrs.version}/CHANGELOG";
     homepage = "https://github.com/kl/sub-batch";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ erictapen ];
+    maintainers = with lib.maintainers; [
+      erictapen
+      kangazero
+    ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "sub-batch";
   };
