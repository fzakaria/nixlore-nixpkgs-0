From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] feedgnuplot: add versionCheckHook
Date: Thu, 22 Oct 2026 22:00:27 +0000
Message-ID: <577547.patch.258a622a36f7@nixpkgs.nixlore.dev>
In-Reply-To: <577547@nixpkgs.nixlore.dev>
References: <577547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577547/commits/258a622a36f76f61559a0cd0e2c2b44eb0672f27
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedgnuplot/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fe/feedgnuplot/package.nix b/pkgs/by-name/fe/feedgnuplot/package.nix
index 890c41098d9c..4d7ed06a7500 100644
--- a/pkgs/by-name/fe/feedgnuplot/package.nix
+++ b/pkgs/by-name/fe/feedgnuplot/package.nix
@@ -9,6 +9,7 @@
   perlPackages,
   stdenv,
   installShellFiles,
+  versionCheckHook,
 }:
 
 let
@@ -66,6 +67,9 @@ perlPackages.buildPerlPackage rec {
     installShellCompletion --zsh completions/zsh/_feedgnuplot
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "General purpose pipe-oriented plotting tool";
     homepage = "https://github.com/dkogan/feedgnuplot/";
