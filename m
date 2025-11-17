From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] conventional-changelog-cli: add version check
Date: Mon, 17 Nov 2025 20:20:31 +0000
Message-ID: <462688.patch.7df611853bc9@nixpkgs.nixlore.dev>
In-Reply-To: <462688@nixpkgs.nixlore.dev>
References: <462688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462688/commits/7df611853bc9ad62879f5712c2007763b7440897
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conventional-changelog-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/conventional-changelog-cli/package.nix b/pkgs/by-name/co/conventional-changelog-cli/package.nix
index a27847b739c5..15f5d6cfcd5e 100644
--- a/pkgs/by-name/co/conventional-changelog-cli/package.nix
+++ b/pkgs/by-name/co/conventional-changelog-cli/package.nix
@@ -5,6 +5,7 @@
   nodejs,
   pnpm,
   makeBinaryWrapper,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -58,6 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-warn '"exports": "./src/index.ts"' '"exports": "./dist/index.js"'
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--use-github-releases"
