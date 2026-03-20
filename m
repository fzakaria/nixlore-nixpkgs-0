From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openstack-rs: 0.13.3 -> 0.13.5
Date: Fri, 20 Mar 2026 21:57:26 +0000
Message-ID: <501776.patch.677f76f509be@nixpkgs.nixlore.dev>
In-Reply-To: <501776@nixpkgs.nixlore.dev>
References: <501776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501776/commits/677f76f509bea8685f16736a6d10a61207055f6d
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/gtema/openstack/releases/tag/v0.13.5
---
 pkgs/by-name/op/openstack-rs/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openstack-rs/package.nix b/pkgs/by-name/op/openstack-rs/package.nix
index a202e2fbd581..972f85e9a4e3 100644
--- a/pkgs/by-name/op/openstack-rs/package.nix
+++ b/pkgs/by-name/op/openstack-rs/package.nix
@@ -6,18 +6,20 @@
   installShellFiles,
   versionCheckHook,
   nix-update-script,
+  cacert,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openstack-rs";
-  version = "0.13.3";
+  version = "0.13.5";
+
   src = fetchFromGitHub {
     owner = "gtema";
     repo = "openstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F9ePn+Fu9/9/rQnF0a+ViezsMtxuojycF4h9e77tm1Y=";
+    hash = "sha256-8Dg1ymrjra6q4WXOUh+qEgyIIh7Z5FinLNc9fFETyFQ=";
   };
 
-  cargoHash = "sha256-nVR0XUjOwiYNEYG/6ViH4biCXyeK5GVkMb/uOvBRFUw=";
+  cargoHash = "sha256-mEYfcv9GViTOB4WoV2tHpWrzcEEcGf0DI9hDhajDvpc=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -30,6 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/osc completion zsh)
   '';
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
   nativeInstallCheckInputs = [ versionCheckHook ];
