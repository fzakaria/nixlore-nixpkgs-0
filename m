From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solo2-cli: 0.2.2 -> 0.3.0-unstable-2026-08-20
Date: Sun, 25 Oct 2026 02:35:17 +0000
Message-ID: <578605.patch.ecb1f644eab9@nixpkgs.nixlore.dev>
In-Reply-To: <578605@nixpkgs.nixlore.dev>
References: <578605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578605/commits/ecb1f644eab9201ee0fabb9244b041795f261bb8
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original solo2-cli was archived on June 19th 2026.

The Solokey organisation now uses a monorepo for the Solo 2 security
key. The cli application is contained inside. Thus update
`meta.homepage` and `src`.

Version 0.2.2 of the application is not included in the monorepo, it
starts from version 0.3.0. A new release has not been made, thus we bump
to unstable.
---
 pkgs/by-name/so/solo2-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/so/solo2-cli/package.nix b/pkgs/by-name/so/solo2-cli/package.nix
index 25eb23630a63..90be93b4e2ea 100644
--- a/pkgs/by-name/so/solo2-cli/package.nix
+++ b/pkgs/by-name/so/solo2-cli/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solo2-cli";
-  version = "0.2.2";
+  version = "0.3.0-unstable-2026-08-20";
 
   src = fetchFromGitHub {
     owner = "solokeys";
-    repo = "solo2-cli";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-7tpO5ir42mIKJXD0NJzEPXi/Xe6LdyEeBQWNfOdgX5I=";
+    repo = "solo2";
+    rev = "45311f0b6761187d409ea3e7ea34f896810eb156";
+    hash = "sha256-OrFynFw1zDafvs8b+JkIn5mCgN+zs6O1w6ChOxtFAvY=";
   };
 
-  cargoHash = "sha256-qD185H6wfW9yuYImTm9hqSgQpUQcKuCESM8riZwmGY0=";
+  cargoHash = "sha256-eSMaIVB/6HOKdE/dCUfIYZqKZeY3qDrPKsJNS/i943M=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
 
   postInstall = ''
-    install -D 70-solo2.rules $out/lib/udev/rules.d/70-solo2.rules
+    install -D cli/70-solo2.rules $out/lib/udev/rules.d/70-solo2.rules
     installShellCompletion target/*/release/solo2.{bash,fish}
     installShellCompletion --zsh target/*/release/_solo2
   '';
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "CLI tool for managing SoloKeys' Solo2 USB security keys";
-    homepage = "https://github.com/solokeys/solo2-cli";
+    homepage = "https://github.com/solokeys/solo2";
     license = with lib.licenses; [
       asl20
       mit
