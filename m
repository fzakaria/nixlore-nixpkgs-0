From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tack: install shell completions
Date: Fri, 27 Nov 2026 05:33:24 +0000
Message-ID: <593975.patch.391d8bdd9fe2@nixpkgs.nixlore.dev>
In-Reply-To: <593975@nixpkgs.nixlore.dev>
References: <593975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593975/commits/391d8bdd9fe247c17d29ce77ced5f37c57d35c34
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tack/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 6f96e199e388..17f8423ca9fe 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
+  stdenv,
+  buildPackages,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
   zstd,
+  installShellFiles,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tack";
@@ -20,7 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-J0U1vSjiqMMFhSJTJlOmV/9BY8Bzc/ijG2HRcgSqm+w=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
   buildInputs = [ zstd ];
 
   prePatch = ''
@@ -29,6 +35,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      tack = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/tack";
+    in
+    ''
+      installShellCompletion --cmd tack \
+        --bash    <(COMPLETE=bash ${tack}) \
+        --zsh     <(COMPLETE=zsh  ${tack}) \
+        --fish    <(COMPLETE=fish ${tack}) \
+        --nushell <(COMPLETE=nu   ${tack})
+    ''
+  );
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
