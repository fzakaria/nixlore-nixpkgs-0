From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitwarden-cli: don't use versionCheckHook
Date: Thu, 16 Oct 2025 17:34:28 +0000
Message-ID: <452659.patch.ac29b02d6743@nixpkgs.nixlore.dev>
In-Reply-To: <452659@nixpkgs.nixlore.dev>
References: <452659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452659/commits/ac29b02d674306d17558b812443683c39a64c93b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd have to set `versionCheckProgram` manually.
But even then, running `bw` requires `$HOME` to be writable but we
cannot pass environment variables to the hook.

Not-cherry-picked-because: #412768 and #411609 were not backported
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 99fe107c25f7..cb8fa8c11cae 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -6,8 +6,6 @@
   nodejs_22,
   perl,
   xcbuild,
-  writableTmpDirAsHomeHook,
-  versionCheckHook,
   nixosTests,
   nix-update-script,
 }:
@@ -85,14 +83,6 @@ buildNpmPackage (finalAttrs: {
     installShellCompletion --cmd bw --zsh <($out/bin/bw completion --shell zsh)
   '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    writableTmpDirAsHomeHook
-    versionCheckHook
-  ];
-  versionCheckKeepEnvironment = [ "HOME" ];
-  versionCheckProgramArg = "--version";
-
   passthru = {
     tests = {
       vaultwarden = nixosTests.vaultwarden.sqlite;
