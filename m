From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] composer-require-checker: add completions and adopt
Date: Fri, 22 Aug 2025 21:19:55 +0000
Message-ID: <435987.patch.39d517103bc5@nixpkgs.nixlore.dev>
In-Reply-To: <435987@nixpkgs.nixlore.dev>
References: <435987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435987/commits/39d517103bc5b0dcfd097ac7d643bd962024fb28
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/composer-require-checker/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/composer-require-checker/package.nix b/pkgs/by-name/co/composer-require-checker/package.nix
index 4e0d8460ad77..18550ae49963 100644
--- a/pkgs/by-name/co/composer-require-checker/package.nix
+++ b/pkgs/by-name/co/composer-require-checker/package.nix
@@ -3,6 +3,7 @@
   fetchgit,
   php,
   versionCheckHook,
+  installShellFiles,
 }:
 
 php.buildComposerProject2 (finalAttrs: {
@@ -18,6 +19,15 @@ php.buildComposerProject2 (finalAttrs: {
 
   vendorHash = "sha256-bNeQEfwXly3LFuEKeSK6J6pRfQF6TNwUqu3SdTswmFI=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd composer-require-checker \
+      --bash <($out/bin/composer-require-checker completion bash) \
+      --fish <($out/bin/composer-require-checker completion fish) \
+      --zsh <($out/bin/composer-require-checker completion zsh)
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
@@ -27,7 +37,7 @@ php.buildComposerProject2 (finalAttrs: {
     homepage = "https://github.com/maglnet/ComposerRequireChecker/";
     changelog = "https://github.com/maglnet/ComposerRequireChecker/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ patka ];
     mainProgram = "composer-require-checker";
   };
 })
