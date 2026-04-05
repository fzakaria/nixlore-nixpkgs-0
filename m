From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftlint: add shell completions support
Date: Sun, 05 Apr 2026 00:47:17 +0000
Message-ID: <506815.patch.7f23d3254c38@nixpkgs.nixlore.dev>
In-Reply-To: <506815@nixpkgs.nixlore.dev>
References: <506815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506815/commits/7f23d3254c381c912f1e2a019b0da6e3149f84c2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftlint/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
index 6de5c097e849..2a861e4c5dde 100644
--- a/pkgs/by-name/sw/swiftlint/package.nix
+++ b/pkgs/by-name/sw/swiftlint/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   unzip,
+  installShellFiles,
   nix-update-script,
   versionCheckHook,
 }:
@@ -19,7 +20,10 @@ stdenvNoCC.mkDerivation rec {
   dontConfigure = true;
   dontBuild = true;
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    unzip
+    installShellFiles
+  ];
 
   sourceRoot = ".";
 
@@ -29,6 +33,13 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd swiftlint \
+      --bash <($out/bin/swiftlint --generate-completion-script bash) \
+      --fish <($out/bin/swiftlint --generate-completion-script fish) \
+      --zsh <($out/bin/swiftlint --generate-completion-script zsh)
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
