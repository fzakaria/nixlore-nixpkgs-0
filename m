From: "Jonas" <1020064+jfietz@user.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jump: add shell completion scripts for bash, zsh, fish
Date: Wed, 12 Nov 2025 14:58:59 +0000
Message-ID: <460956.patch.17d0394864c9@nixpkgs.nixlore.dev>
In-Reply-To: <460956@nixpkgs.nixlore.dev>
References: <460956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460956/commits/17d0394864c98aa2fc4519419ca98dfe59d9ee98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the shell completion scripts is a core step for integrating with
supported shells: https://github.com/gsamokovarov/jump?tab=readme-ov-file#integration

(cherry picked from commit cd4aef9809d155e17b1cf496502f732bd5e5896d)
---
 pkgs/by-name/ju/jump/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/jump/package.nix b/pkgs/by-name/ju/jump/package.nix
index 02b97d03a839..d7e8bab0ba06 100644
--- a/pkgs/by-name/ju/jump/package.nix
+++ b/pkgs/by-name/ju/jump/package.nix
@@ -3,8 +3,9 @@
   fetchFromGitHub,
   lib,
   installShellFiles,
+  stdenv,
+  writableTmpDirAsHomeHook,
 }:
-
 buildGoModule rec {
   pname = "jump";
   version = "0.51.0";
@@ -18,7 +19,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-nMUqZWdq//q/DNthvpKiYLq8f95O0QoItyX5w4vHzSA=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
 
   ldflags = [
     "-s"
@@ -27,6 +31,12 @@ buildGoModule rec {
 
   postInstall = ''
     installManPage man/j.1 man/jump.1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd jump \
+       --bash <($out/bin/jump shell bash) \
+       --fish <($out/bin/jump shell fish) \
+       --zsh <($out/bin/jump shell zsh)
   '';
 
   meta = with lib; {
