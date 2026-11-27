From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tanka: 0.40.1 -> 0.40.2
Date: Fri, 27 Nov 2026 23:30:26 +0000
Message-ID: <594384.patch.a14d73c0a74a@nixpkgs.nixlore.dev>
In-Reply-To: <594384@nixpkgs.nixlore.dev>
References: <594384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594384/commits/a14d73c0a74a186b30528a3b1a4c180a97c6c421
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ta/tanka/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tanka/package.nix b/pkgs/by-name/ta/tanka/package.nix
index 21ad35e657a2..e1a54ba324fe 100644
--- a/pkgs/by-name/ta/tanka/package.nix
+++ b/pkgs/by-name/ta/tanka/package.nix
@@ -3,17 +3,19 @@
   fetchFromGitHub,
   lib,
   installShellFiles,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "tanka";
-  version = "0.40.1";
+  version = "0.40.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "tanka";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/h9W2BIPfc1ts8bm/NM6l//L/Qv+mfvUT/rZVi23Qj4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xJUEVYZvSbTNKqB0jO17cSO7ndsih8qsiFZ1NcJLlXU=";
   };
 
   vendorHash = "sha256-X0rPhhZUJ5slXsEII/w0iRIBKLuBKVTDOQCExQyyh9A=";
@@ -61,9 +63,15 @@ buildGoModule (finalAttrs: {
       --zsh tk.zsh
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Flexible, reusable and concise configuration for Kubernetes";
     homepage = "https://tanka.dev";
+    changelog = "https://github.com/grafana/tanka/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "tk";
