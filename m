From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chezmoi: 2.70.3 -> 2.70.5
Date: Sun, 07 Jun 2026 09:39:10 +0000
Message-ID: <529085.patch.1eebcae9e2e4@nixpkgs.nixlore.dev>
In-Reply-To: <529085@nixpkgs.nixlore.dev>
References: <529085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529085/commits/1eebcae9e2e43485fab25a9216ec9bf8397e872d
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chezmoi/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chezmoi/package.nix b/pkgs/by-name/ch/chezmoi/package.nix
index 8ba61f5cbe4b..19381427b27f 100644
--- a/pkgs/by-name/ch/chezmoi/package.nix
+++ b/pkgs/by-name/ch/chezmoi/package.nix
@@ -1,22 +1,23 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "chezmoi";
-  version = "2.70.3";
+  version = "2.70.5";
 
   src = fetchFromGitHub {
     owner = "twpayne";
     repo = "chezmoi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1O2KXDOs9U079A12oJ5reIO5HXyrn4+hfKfQiadFEM4=";
+    hash = "sha256-KvPUIucPW+vTJ9HY1rtD9nwyei+JHhYGSBRDtEh8PGg=";
   };
 
-  vendorHash = "sha256-vejh1aeniksXJ7xda8fEYiqe4FEsYzJpGMtr59uHByY=";
+  vendorHash = "sha256-jCKO/ih/HRLZ5hv4Ib8qB9kIJagJQq79wtSqBi+BgCY=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,6 +40,8 @@ buildGo125Module (finalAttrs: {
     installShellCompletion --zsh completions/chezmoi.zsh
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Manage your dotfiles across multiple machines, securely";
     homepage = "https://www.chezmoi.io/";
