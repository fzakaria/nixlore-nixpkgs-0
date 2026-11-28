From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose: 3.30.0 -> 3.30.2
Date: Sat, 28 Nov 2026 02:59:05 +0000
Message-ID: <594437.patch.937e957d6153@nixpkgs.nixlore.dev>
In-Reply-To: <594437@nixpkgs.nixlore.dev>
References: <594437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594437/commits/937e957d6153ff9b20e75e470bdcae8514549860
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/go/goose/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goose/package.nix b/pkgs/by-name/go/goose/package.nix
index 6081710c9857..35a11fbdab3e 100644
--- a/pkgs/by-name/go/goose/package.nix
+++ b/pkgs/by-name/go/goose/package.nix
@@ -3,21 +3,23 @@
   buildGoModule,
   fetchFromGitHub,
   stdenv,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "goose";
-  version = "3.30.0";
+  version = "3.30.2";
 
   src = fetchFromGitHub {
     owner = "pressly";
     repo = "goose";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-pWpvqXcWo5syU4eoMoJ34s+oBX+3qafjG1bUGYI6XuM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6DK92Dcm7EBlSxkUXRTyFELW8boh/hfCGY48r46bYS4=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-nphSQeak6TkYLZiwIB/iJMUvtm+gJEcqUG6gteWIcTs=";
+  vendorHash = "sha256-P++7aP2OB2tVc/wm3eipfk+R3lmk5byBi8cU6/ngbX8=";
 
   # skipping: end-to-end tests require a docker daemon
   postPatch = ''
@@ -43,7 +45,13 @@ buildGoModule (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
+    changelog = "https://github.com/pressly/goose/releases/tag/v${finalAttrs.version}";
     description = "Database migration tool which supports SQL migrations and Go functions";
     homepage = "https://pressly.github.io/goose/";
     license = lib.licenses.mit;
