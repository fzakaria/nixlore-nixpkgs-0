From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gostatic: 2.35 -> 2.36
Date: Sun, 08 Nov 2026 09:13:35 +0000
Message-ID: <584875.patch.1786fae28fd4@nixpkgs.nixlore.dev>
In-Reply-To: <584875@nixpkgs.nixlore.dev>
References: <584875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584875/commits/1786fae28fd499e2b6930448e8d18c38cf2bdb30
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/go/gostatic/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gostatic/package.nix b/pkgs/by-name/go/gostatic/package.nix
index 503027628352..0f86fcf0832f 100644
--- a/pkgs/by-name/go/gostatic/package.nix
+++ b/pkgs/by-name/go/gostatic/package.nix
@@ -2,20 +2,29 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gostatic";
-  version = "2.35";
+  version = "2.36";
 
   src = fetchFromGitHub {
     owner = "sansolovyov";
     repo = "gostatic";
-    rev = finalAttrs.version;
-    hash = "sha256-pxk9tauB7u0oe6g4maHh+dREZXKwMz44v3KB43yYW6c=";
+    tag = finalAttrs.version;
+    hash = "sha256-5ytySvev1oyLeLJ/d+z/ZV0Ejr6pAvsORXKkrSmAQbw=";
   };
 
-  vendorHash = "sha256-9YCt9crLuYjd+TUXJyx/EAYIMWM5TD+ZyzLeu0RMxVc=";
+  vendorHash = "sha256-+Kv33MCzyzNVBokYz6A8Wa5nyMCnwSAYqy5o+4sMNWQ=";
+
+  # go.mod declares "go 1.16", but the vendored golang.org/x/sys needs unsafe.Slice (Go 1.17)
+  preBuild = ''
+    substituteInPlace go.mod --replace-fail "go 1.16" "go 1.17"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Fast static site generator";
