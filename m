From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zpaqfranz: 65.22 -> 66.1
Date: Fri, 04 Dec 2026 05:25:47 +0000
Message-ID: <597348.patch.60409cbaa17f@nixpkgs.nixlore.dev>
In-Reply-To: <597348@nixpkgs.nixlore.dev>
References: <597348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597348/commits/60409cbaa17f7c794e1aff1b882260d74006feaf
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fcorbelli/zpaqfranz/releases/tag/66.1

Assisted-by: Claude Code
---
 pkgs/by-name/zp/zpaqfranz/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zp/zpaqfranz/package.nix b/pkgs/by-name/zp/zpaqfranz/package.nix
index 22ea5d08c04a..e9d323733fbe 100644
--- a/pkgs/by-name/zp/zpaqfranz/package.nix
+++ b/pkgs/by-name/zp/zpaqfranz/package.nix
@@ -3,23 +3,27 @@
   stdenv,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zpaqfranz";
-  version = "65.22";
+  version = "66.1";
 
   src = fetchFromGitHub {
     owner = "fcorbelli";
     repo = "zpaqfranz";
     tag = finalAttrs.version;
-    hash = "sha256-pzBmTxzAadazgPN3KihWYxpybc1Pl3JdGrVX7Iqrjb0=";
+    hash = "sha256-fD4xECiJokB6cP9gcooV8sC2vBpsd3kjyomrOtaUcww=";
   };
 
   nativeBuildInputs = [
     installShellFiles
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   buildPhase = ''
     runHook preBuild
 
