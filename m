From: "Paavo Pokkinen" <paavo.pokkinen@modernpath.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atmos: 1.194.1 -> 1.212.0
Date: Thu, 26 Mar 2026 11:43:47 +0000
Message-ID: <503719.patch.0f0f4fa42cfd@nixpkgs.nixlore.dev>
In-Reply-To: <503719@nixpkgs.nixlore.dev>
References: <503719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503719/commits/0f0f4fa42cfdc24ad936256b1b9f55b2c386bc2d
X-GitHub-Login: paveq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yongun Seong <yseong.p@gmail.com>
---
 pkgs/by-name/at/atmos/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index 78e6c6c27e68..99fcbb424bdb 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -3,21 +3,23 @@
   buildGoModule,
   fetchFromGitHub,
   terraform,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "atmos";
-  version = "1.194.1";
+  version = "1.212.0";
 
   src = fetchFromGitHub {
     owner = "cloudposse";
     repo = "atmos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vQVkuvmqVbwvpcfzgNfI0aGKhEIaQC2626nBppoNsuM=";
+    hash = "sha256-WrZ8DkuCTmhkgDfFGZg/jDOY8LasufFI6tkDbRFHkP0=";
   };
 
-  vendorHash = "sha256-5ScxdWUoxs4unQ0IdTpQ0s6Dr0uOmdaRmYRWknVUGOU=";
-
+  vendorHash = "sha256-WHGXjxYWIbcddqtABtImxoXXbWGGt74ngqhFh4RaNlU=";
+  subPackages = [ "." ];
+  env.CGO_ENABLED = 0;
   ldflags = [
     "-s"
     "-w"
@@ -55,4 +57,11 @@ buildGoModule (finalAttrs: {
     mainProgram = "atmos";
     license = lib.licenses.asl20;
   };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
 })
