From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] concurrently: add version checking
Date: Sun, 28 Dec 2025 14:02:26 +0000
Message-ID: <474809.patch.154d6e663371@nixpkgs.nixlore.dev>
In-Reply-To: <474809@nixpkgs.nixlore.dev>
References: <474809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474809/commits/154d6e66337149886f96e963def0132d7032aa51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2bb6c99fbfeb59fd3f7071726677404672fb7b18)
---
 pkgs/by-name/co/concurrently/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/concurrently/package.nix b/pkgs/by-name/co/concurrently/package.nix
index 0f2f9a90ee2e..53a929890bce 100644
--- a/pkgs/by-name/co/concurrently/package.nix
+++ b/pkgs/by-name/co/concurrently/package.nix
@@ -7,6 +7,7 @@
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
+  versionCheckHook,
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
