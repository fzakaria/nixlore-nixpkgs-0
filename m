From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bottom: use `writableTmpDirAsHomeHook`
Date: Sun, 16 Nov 2025 16:42:16 +0000
Message-ID: <462295.patch.ed3a52e41ffd@nixpkgs.nixlore.dev>
In-Reply-To: <462295@nixpkgs.nixlore.dev>
References: <462295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462295/commits/ed3a52e41ffd69758344093c4da445e797ef2c1a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
index 0fec463ee282..b649db34aa16 100644
--- a/pkgs/by-name/bo/bottom/package.nix
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoAddDriverRunpath,
   installShellFiles,
+  writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
 }:
@@ -26,6 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
+  env = {
+    BTM_GENERATE = true;
+  };
+
   postInstall = ''
     installManPage target/tmp/bottom/manpage/btm.1
     installShellCompletion \
@@ -35,17 +40,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm444 desktop/bottom.desktop -t $out/share/applications
   '';
 
-  preCheck = ''
-    HOME=$(mktemp -d)
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
   versionCheckProgram = "${placeholder "out"}/bin/btm";
-
-  BTM_GENERATE = true;
+  versionCheckProgramArg = "--version";
 
   passthru = {
     updateScript = nix-update-script { };
