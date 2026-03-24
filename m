From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-branchless: add version check
Date: Tue, 24 Mar 2026 13:29:30 +0000
Message-ID: <503055.patch.e49ca5eb1ec8@nixpkgs.nixlore.dev>
In-Reply-To: <503055@nixpkgs.nixlore.dev>
References: <503055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503055/commits/e49ca5eb1ec80b1d7f5e97b9f677e11eef478d3a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-branchless/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
index 3d3e71250e5c..73959b3c026c 100644
--- a/pkgs/by-name/gi/git-branchless/package.nix
+++ b/pkgs/by-name/gi/git-branchless/package.nix
@@ -8,6 +8,7 @@
   rustPlatform,
   sqlite,
   stdenv,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -67,6 +68,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_switch_auto_switch_interactive"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "Suite of tools to help you visualize, navigate, manipulate, and repair your commit history";
     homepage = "https://github.com/arxanas/git-branchless";
