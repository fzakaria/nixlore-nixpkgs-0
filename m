From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] phpPackages.castor: fix darwin build
Date: Thu, 15 Oct 2026 15:27:55 +0000
Message-ID: <574504.patch.e273ceb291ce@nixpkgs.nixlore.dev>
In-Reply-To: <574504@nixpkgs.nixlore.dev>
References: <574504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574504/commits/e273ceb291ce28a25e9bfff48fff0ee8002272f4
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/castor/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
index 8f5ef0efc5d8..d9b33869413f 100644
--- a/pkgs/development/php-packages/castor/default.nix
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -5,6 +5,7 @@
   php,
   nix-update-script,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 php.buildComposerProject2 (finalAttrs: {
@@ -20,7 +21,10 @@ php.buildComposerProject2 (finalAttrs: {
 
   vendorHash = "sha256-4YNO5dNtZnnP/UFUax/GQ+UBcIbzXfYwB7yQv6Mf7ig=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
 
   # install shell completions
   postInstall = ''
@@ -32,6 +36,7 @@ php.buildComposerProject2 (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   passthru = {
     updateScript = nix-update-script { };
