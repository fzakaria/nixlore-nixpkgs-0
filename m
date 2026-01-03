From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitra: create mitra shell completions for bash/fish/zsh
Date: Sat, 03 Jan 2026 15:52:25 +0000
Message-ID: <476632.patch.09a408847bd2@nixpkgs.nixlore.dev>
In-Reply-To: <476632@nixpkgs.nixlore.dev>
References: <476632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476632/commits/09a408847bd26269d91f46d555f7d1194f4a0d96
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitra/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index 52c86feb8c44..a4445000edbd 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitea,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,6 +32,17 @@ rustPlatform.buildRustPackage rec {
     "production"
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mitra \
+      --bash <($out/bin/mitra completion --shell bash) \
+      --fish <($out/bin/mitra completion --shell fish) \
+      --zsh <($out/bin/mitra completion --shell zsh)
+  '';
+
   meta = {
     description = "Federated micro-blogging platform";
     homepage = "https://codeberg.org/silverpill/mitra";
