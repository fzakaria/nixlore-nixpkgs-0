From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 3.4.6 -> 3.5.6
Date: Fri, 30 Oct 2026 19:57:33 +0000
Message-ID: <581110.patch.3c4cafe79f36@nixpkgs.nixlore.dev>
In-Reply-To: <581110@nixpkgs.nixlore.dev>
References: <581110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581110/commits/3c4cafe79f366418806ae6a11ad0fcf5106551ec
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UI moved from Yarn to pnpm in 3.5 (ui/yarn.lock is gone, ui/pnpm-lock.yaml
is new). Fetch the UI dependencies with fetchPnpmDeps and build with
pnpmConfigHook. Upstream pins pnpm@10.

Changelog: https://github.com/argoproj/argo-cd/releases/tag/v3.5.6

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ar/argocd/package.nix | 38 +++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index faaef8acbbfb..b9b480946b97 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -5,47 +5,57 @@
   installShellFiles,
   nix-update-script,
   stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
   nodejs,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "argocd";
-  version = "3.4.6";
+  version = "3.5.6";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dpn4KHKs766/cmh0gLwaFExQ2tMRbdXZK+2v2jM3iF8=";
+    hash = "sha256-Gv/7K3eU80ncOyHq/OPKneQTOVcsuYkJ2F9YiqNOdEU=";
   };
 
-  ui = stdenv.mkDerivation {
+  ui = stdenv.mkDerivation (uiAttrs: {
     pname = "argocd-ui";
     inherit (finalAttrs) version;
     src = finalAttrs.src + "/ui";
 
-    offlineCache = fetchYarnDeps {
-      yarnLock = "${finalAttrs.src}/ui/yarn.lock";
-      hash = "sha256-/B7FviD0a3VDmbbM59Ksmr8apuTRHrRbTtfX4QgO8JM=";
+    pnpmDeps = fetchPnpmDeps {
+      inherit (uiAttrs) pname version src;
+      pnpm = pnpm_10;
+      fetcherVersion = 4;
+      hash = "sha256-WO0wDFGESRaWVbiXkHm6oX1CNAvYiScL60Vta4/FVAI=";
     };
 
     nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
+      pnpmConfigHook
+      pnpm_10
       nodejs
     ];
 
-    postInstall = ''
+    buildPhase = ''
+      runHook preBuild
+      pnpm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
       mkdir -p $out
       cp -r dist $out/dist
+      runHook postInstall
     '';
-  };
+  });
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-yzVSMdupFdrYUWMCPFhiYTnjCDGZo4Se0osXbCvB7gM=";
+  vendorHash = "sha256-RxBSSnCBcFEXP5iZo6nr5FihOIJH4dYB2bMHbvqANQc=";
 
   # Set target as ./cmd per cli-local
   # https://github.com/argoproj/argo-cd/blob/master/Makefile
