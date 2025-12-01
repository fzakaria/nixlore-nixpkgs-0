From: "Petr Portnov" <mrjarviscraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cargo-bundle: add nix-update-script
Date: Mon, 01 Dec 2025 14:57:05 +0000
Message-ID: <466845.patch.f958655ab854@nixpkgs.nixlore.dev>
In-Reply-To: <466845@nixpkgs.nixlore.dev>
References: <466845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466845/commits/f958655ab8542117cb7fc89755069d8dd3b780ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc1e10e42d4d5cdebd1282578109ba2b1a0d0b47)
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
