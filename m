From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acli: 1.3.36-stable -> 1.3.41-stable
Date: Wed, 18 Nov 2026 07:03:12 +0000
Message-ID: <589778.patch.39b1c4c87f2d@nixpkgs.nixlore.dev>
In-Reply-To: <589778@nixpkgs.nixlore.dev>
References: <589778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589778/commits/39b1c4c87f2d3fe224fe99d5f70bb0f5c2ec29d0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acli/sources.json  | 14 +++++++-------
 pkgs/by-name/ac/acli/unwrapped.nix | 25 ++-----------------------
 2 files changed, 9 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ac/acli/sources.json b/pkgs/by-name/ac/acli/sources.json
index 8773cf4bd361..9a91ae920170 100644
--- a/pkgs/by-name/ac/acli/sources.json
+++ b/pkgs/by-name/ac/acli/sources.json
@@ -1,17 +1,17 @@
 {
-  "version": "1.3.36-stable",
+  "version": "1.3.41-stable",
   "sources": {
     "aarch64-darwin": {
-      "url": "https://acli.atlassian.com/darwin/1.3.36-stable/acli_1.3.36-stable_darwin_arm64.tar.gz",
-      "sha256": "f5307d1518364c20f35f92c745bfc1282a41b4cd4a4c83dfdf4e50d4e0ca3945"
+      "url": "https://acli.atlassian.com/darwin/1.3.41-stable/acli_1.3.41-stable_darwin_arm64.tar.gz",
+      "sha256": "2e859178c6b5079374e28a486f9e11d38a942cfb49457f60ab76d04146518912"
     },
     "aarch64-linux": {
-      "url": "https://acli.atlassian.com/linux/1.3.36-stable/acli_1.3.36-stable_linux_arm64.tar.gz",
-      "sha256": "4c404a2a0cb98e516502b6f528ad70fb95187aebf744ea108f0632e41984d0bd"
+      "url": "https://acli.atlassian.com/linux/1.3.41-stable/acli_1.3.41-stable_linux_arm64.tar.gz",
+      "sha256": "8fc76175d2b1e11f9b9a817160c51115d023fcac548a041ec1cc6a4c73ac17ba"
     },
     "x86_64-linux": {
-      "url": "https://acli.atlassian.com/linux/1.3.36-stable/acli_1.3.36-stable_linux_amd64.tar.gz",
-      "sha256": "b6a9d70fd107ce5e284380d110d2eaee82155c4fc90f7bb17612213c9a1087e1"
+      "url": "https://acli.atlassian.com/linux/1.3.41-stable/acli_1.3.41-stable_linux_amd64.tar.gz",
+      "sha256": "fbc8cd5fa1476dfa045ea91d259157d3910e6b8b46eebe7be2d43d9bdcd69541"
     }
   }
 }
diff --git a/pkgs/by-name/ac/acli/unwrapped.nix b/pkgs/by-name/ac/acli/unwrapped.nix
index 8118da0d6f30..237613c40219 100644
--- a/pkgs/by-name/ac/acli/unwrapped.nix
+++ b/pkgs/by-name/ac/acli/unwrapped.nix
@@ -1,14 +1,6 @@
 {
-  lib,
   stdenvNoCC,
-  fetchurl,
   versionCheckHook,
-  installShellFiles,
-
-  writeShellApplication,
-  curl,
-  gnugrep,
-  common-updater-scripts,
 
   pname ? "acli-unwrapped",
   src,
@@ -16,7 +8,7 @@
   meta,
   updateScript,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   inherit
     pname
     src
@@ -26,23 +18,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
-  nativeBuildInputs = [ installShellFiles ];
-
   installPhase = ''
     runHook preInstall
 
     install -Dm755 acli $out/bin/acli
-  ''
-  + lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
-    installShellCompletion --cmd acli \
-      --bash <($out/bin/acli completion bash) \
-      --fish <($out/bin/acli completion fish) \
-      --zsh <($out/bin/acli completion zsh)
 
-    mkdir -p $out/share/powershell
-    $out/bin/acli completion powershell > $out/share/powershell/acli.Completion.ps1
-  ''
-  + ''
     runHook postInstall
   '';
 
@@ -53,5 +33,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-v";
   doInstallCheck = true;
-
-})
+}
