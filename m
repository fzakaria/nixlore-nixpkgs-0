From: "DPDmancul" <davide.peressoni@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpaperd: add man pages and shell completions
Date: Mon, 04 Aug 2025 21:53:58 +0000
Message-ID: <431038.patch.1ca98b865909@nixpkgs.nixlore.dev>
In-Reply-To: <431038@nixpkgs.nixlore.dev>
References: <431038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431038/commits/1ca98b8659093113a32d08381216915f8fa8e52b
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #430409
---
 pkgs/by-name/wp/wpaperd/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/wp/wpaperd/package.nix b/pkgs/by-name/wp/wpaperd/package.nix
index f65b27b1ce4b..6e6ccc9466a6 100644
--- a/pkgs/by-name/wp/wpaperd/package.nix
+++ b/pkgs/by-name/wp/wpaperd/package.nix
@@ -7,6 +7,8 @@
   wayland,
   libGL,
   dav1d,
+  installShellFiles,
+  scdoc,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -24,6 +26,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
+    scdoc
   ];
   buildInputs = [
     wayland
@@ -36,6 +40,20 @@ rustPlatform.buildRustPackage rec {
     "avif"
   ];
 
+  postBuild = ''
+    scdoc < man/wpaperd-output.5.scd > man/wpaperd-output.5
+  '';
+
+  postInstall =
+    let
+      targetDir = "target/*/$cargoBuildType";
+    in
+    ''
+      installShellCompletion ${targetDir}/completions/*.{bash,fish}
+      installShellCompletion --zsh ${targetDir}/completions/_*
+      installManPage ${targetDir}/man/*.1 man/*.5
+    '';
+
   meta = with lib; {
     description = "Minimal wallpaper daemon for Wayland";
     longDescription = ''
