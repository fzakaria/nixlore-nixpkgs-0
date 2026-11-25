From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brev-cli: 0.6.316 -> 0.6.337
Date: Wed, 25 Nov 2026 04:46:47 +0000
Message-ID: <592817.patch.3b61f95e7290@nixpkgs.nixlore.dev>
In-Reply-To: <592817@nixpkgs.nixlore.dev>
References: <592817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592817/commits/3b61f95e7290d5c9fb12d486e2fc979c47a11678
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/br/brev-cli/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/br/brev-cli/package.nix b/pkgs/by-name/br/brev-cli/package.nix
index 9d07bfff639a..f4872c452607 100644
--- a/pkgs/by-name/br/brev-cli/package.nix
+++ b/pkgs/by-name/br/brev-cli/package.nix
@@ -2,34 +2,43 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "brev-cli";
-  version = "0.6.316";
+  version = "0.6.337";
 
   src = fetchFromGitHub {
     owner = "brevdev";
     repo = "brev-cli";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-L1NpFbZXHxQQJzcLHkOIcCnHu9HRybM0R+Iz1qOheGs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-P6LBVQEP/HuKufYrPnn86ZI4a9x+UoZJHalaA0c4heQ=";
   };
 
-  vendorHash = "sha256-CzGuEbq4I1ygYQsoyyXC6gDBMLg21dKQTKkrbwpAR2U=";
+  vendorHash = "sha256-hDWqhwdaMkeXSMRJmv+ElL9EvpWTPXgvAxx0Mo/WHNU=";
 
-  env.CGO_ENABLED = 0;
   subPackages = [ "." ];
 
+  # go-nvml needs lazy binding of libnvidia-ml symbols
+  hardeningDisable = [ "bindnow" ];
+
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/brevdev/brev-cli/pkg/cmd/version.Version=${finalAttrs.src.rev}"
+    "-X github.com/brevdev/brev-cli/pkg/cmd/version.Version=${finalAttrs.src.tag}"
   ];
 
   postInstall = ''
     mv $out/bin/brev-cli $out/bin/brev
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Connect your laptop to cloud computers";
     mainProgram = "brev";
