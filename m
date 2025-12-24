From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snitch: 0.1.9 -> 0.2.0
Date: Wed, 24 Dec 2025 13:06:50 +0000
Message-ID: <473851.patch.c3de9fd9293d@nixpkgs.nixlore.dev>
In-Reply-To: <473851@nixpkgs.nixlore.dev>
References: <473851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473851/commits/c3de9fd9293df90a2dbe06440057a89e8586893d
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/karol-broda/snitch/releases/tag/v0.2.0
Diff: https://github.com/karol-broda/snitch/compare/v0.1.9...v0.2.0

PROPOSITION
---
 pkgs/by-name/sn/snitch/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sn/snitch/package.nix b/pkgs/by-name/sn/snitch/package.nix
index c8d44fbe9044..37495236aa28 100644
--- a/pkgs/by-name/sn/snitch/package.nix
+++ b/pkgs/by-name/sn/snitch/package.nix
@@ -3,22 +3,30 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  apple-sdk_15,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "snitch";
-  version = "0.1.9";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "karol-broda";
     repo = "snitch";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/0MYXKBat+OumuXnS8XSiMslNHUopVDFO4RdYGECfI8=";
+    hash = "sha256-krZf6bx1CZGgwg7cu2f2dzPYFEU4rM/nZjGtkXgGQkM=";
   };
 
   vendorHash = "sha256-fX3wOqeOgjH7AuWGxPQxJ+wbhp240CW8tiF4rVUUDzk=";
 
+  postPatch = ''
+    substituteInPlace cmd/version.go \
+      --replace-fail \
+        'Version = "dev"' \
+        'Version = "${finalAttrs.version}"'
+  '';
+
   # these below settings (env, buildInputs, ldflags) copied from
   # https://github.com/karol-broda/snitch/blob/master/flake.nix
 
@@ -27,17 +35,23 @@ buildGoModule (finalAttrs: {
     CGO_ENABLED = if stdenv.hostPlatform.isDarwin then 1 else 0;
   };
 
-  # darwin: use macOS 15 SDK for SecTrustCopyCertificateChain (Go 1.25 crypto/x509)
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
-
   ldflags = [
     "-s"
-    "-w"
     "-X snitch/cmd.Version=${finalAttrs.version}"
     "-X snitch/cmd.Commit=v${finalAttrs.version}"
     "-X snitch/cmd.Date=1970-01-01"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "friendlier ss / netstat for humans";
     homepage = "https://github.com/karol-broda/snitch";
