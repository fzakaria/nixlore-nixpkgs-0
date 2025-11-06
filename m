From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] temporal: Add versionCheckHook
Date: Thu, 06 Nov 2025 21:42:35 +0000
Message-ID: <459270.patch.aaa57eda49d1@nixpkgs.nixlore.dev>
In-Reply-To: <459270@nixpkgs.nixlore.dev>
References: <459270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459270/commits/aaa57eda49d105e9b961b1e2cb288740d6e3e837
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/te/temporal/package.nix b/pkgs/by-name/te/temporal/package.nix
index f2cc1a5cc3ec..db2982655dda 100644
--- a/pkgs/by-name/te/temporal/package.nix
+++ b/pkgs/by-name/te/temporal/package.nix
@@ -5,6 +5,7 @@
   nixosTests,
   testers,
   temporal,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -47,6 +48,12 @@ buildGoModule rec {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   passthru.tests = {
     inherit (nixosTests) temporal;
     version = testers.testVersion {
