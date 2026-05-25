From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstk: 0.6.0 -> 0.9.0
Date: Mon, 25 May 2026 14:46:44 +0000
Message-ID: <524047.patch.1d223a99092b@nixpkgs.nixlore.dev>
In-Reply-To: <524047@nixpkgs.nixlore.dev>
References: <524047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524047/commits/1d223a99092bf077266c11e43a3f385234634d6e
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-updates were failing as the package's tests have started to
require a writeable home dir.
---
 pkgs/by-name/ls/lstk/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
index 0644919e017e..852358acc641 100644
--- a/pkgs/by-name/ls/lstk/package.nix
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -3,10 +3,11 @@
   buildGoModule,
   lib,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 buildGoModule (finalAttrs: {
   pname = "lstk";
-  version = "0.6.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -14,15 +15,17 @@ buildGoModule (finalAttrs: {
     owner = "localstack";
     repo = "lstk";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-sK3xtmbXxoqKGpFPscKxqy/8rr+G6tpcKXtRL9FLMK0=";
+    sha256 = "sha256-wfU7b70SZfv/4hvTRAqfE807dyUW32j2M1V/k3R2Z20=";
   };
 
-  vendorHash = "sha256-wXSFZpZUaeBNevirGIG1qsrroK3S5ccZZ31z8pRdmKM=";
+  vendorHash = "sha256-y1qzHSKJS2k98UicoUPmctsGQGiXweNbWKMsFpvYBMo=";
 
   excludedPackages = "test/integration";
 
   __darwinAllowLocalNetworking = true;
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
