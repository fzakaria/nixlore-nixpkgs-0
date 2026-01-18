From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lurk: add version checking
Date: Sun, 18 Jan 2026 18:04:58 +0000
Message-ID: <481378.patch.8c5e6c15081a@nixpkgs.nixlore.dev>
In-Reply-To: <481378@nixpkgs.nixlore.dev>
References: <481378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481378/commits/8c5e6c15081a5e7fdecc250c8a5f70c566652b81
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lurk/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/lu/lurk/package.nix b/pkgs/by-name/lu/lurk/package.nix
index 71952012f16e..8f36a05f6361 100644
--- a/pkgs/by-name/lu/lurk/package.nix
+++ b/pkgs/by-name/lu/lurk/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchpatch,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,6 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/bin/ls' 'ls'
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
   meta = {
     changelog = "https://github.com/jakwai01/lurk/releases/tag/v${finalAttrs.version}";
     description = "Simple and pretty alternative to strace";
