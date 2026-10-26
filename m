From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/41] feedgnuplot: add versionCheckHook
Date: Mon, 26 Oct 2026 11:58:46 +0000
Message-ID: <579193.patch.352a576bb04c@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/352a576bb04ca727dc29f5da540f0c09558f16bf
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
