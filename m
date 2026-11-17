From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minikube: Add nix-update-script
Date: Tue, 17 Nov 2026 15:22:51 +0000
Message-ID: <589555.patch.86add86ac39d@nixpkgs.nixlore.dev>
In-Reply-To: <589555@nixpkgs.nixlore.dev>
References: <589555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589555/commits/86add86ac39d1361266511cb9ba09b8cd93dd582
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minikube/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 92cd4d2a7b86..89e523b15750 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -13,6 +13,7 @@
   withVfkit ? false,
   vfkit,
   makeWrapper,
+  nix-update-script,
   writableTmpDirAsHomeHook,
   OVMF,
   versionCheckHook,
@@ -109,6 +110,8 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://minikube.sigs.k8s.io";
     description = "Tool that makes it easy to run Kubernetes locally";
