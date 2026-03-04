From: "Giannin" <contact@giannin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harper: add vscode extension to passtru tests
Date: Wed, 04 Mar 2026 16:24:48 +0000
Message-ID: <496604.patch.190c35f67e8a@nixpkgs.nixlore.dev>
In-Reply-To: <496604@nixpkgs.nixlore.dev>
References: <496604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496604/commits/190c35f67e8ac3160c15b413edc961fefbd699e3
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harper/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index f73784c0f341..37cf1c638e0d 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
+  vscode-extensions,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -29,7 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=harper-ls"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = vscode-extensions.elijah-potter.harper;
+    updateScript = nix-update-script { };
+  };
 
   nativeInstallCheckInputs = [
     versionCheckHook
