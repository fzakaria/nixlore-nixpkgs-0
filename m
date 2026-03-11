From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k2tf: add install check and update script
Date: Wed, 11 Mar 2026 03:57:36 +0000
Message-ID: <498716.patch.69720f6041fe@nixpkgs.nixlore.dev>
In-Reply-To: <498716@nixpkgs.nixlore.dev>
References: <498716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498716/commits/69720f6041fe8b5be77ca70e69f7422b348f7cc0
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k2/k2tf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/k2/k2tf/package.nix b/pkgs/by-name/k2/k2tf/package.nix
index 5978085a74e2..8020b672613b 100644
--- a/pkgs/by-name/k2/k2tf/package.nix
+++ b/pkgs/by-name/k2/k2tf/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -27,6 +29,11 @@ buildGoModule (finalAttrs: {
     "-X main.commit=v${finalAttrs.version}"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Kubernetes YAML to Terraform HCL converter";
     mainProgram = "k2tf";
