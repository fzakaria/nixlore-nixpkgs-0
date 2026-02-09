From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yo: add install check and update script
Date: Mon, 09 Feb 2026 03:07:45 +0000
Message-ID: <488571.patch.d4f1ad9f8b0d@nixpkgs.nixlore.dev>
In-Reply-To: <488571@nixpkgs.nixlore.dev>
References: <488571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488571/commits/d4f1ad9f8b0dd65ee81ce12a021f25e4f0acdf26
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix
index 62818e94da1e..a2454402a003 100644
--- a/pkgs/by-name/yo/yo/package.nix
+++ b/pkgs/by-name/yo/yo/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -19,6 +21,11 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI tool for running Yeoman generators";
     homepage = "https://github.com/yeoman/yo";
