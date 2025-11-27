From: "Petr Portnov" <mrjarviscraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cargo-bundle: add nix-update-script
Date: Thu, 27 Nov 2025 15:01:01 +0000
Message-ID: <465636.patch.fc1e10e42d4d@nixpkgs.nixlore.dev>
In-Reply-To: <465636@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636/commits/fc1e10e42d4d5cdebd1282578109ba2b1a0d0b47
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bundle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index bd4c9a5f2753..54eb345f941b 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -10,6 +10,7 @@
   squashfsTools,
   makeWrapper,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,6 +46,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Wrap rust executables in OS-specific app bundles";
     mainProgram = "cargo-bundle";
