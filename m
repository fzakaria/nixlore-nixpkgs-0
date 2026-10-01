From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aliyun-cli: add a versionCheckHook install check
Date: Thu, 01 Oct 2026 07:47:07 +0000
Message-ID: <568922.patch.8285cc4a409d@nixpkgs.nixlore.dev>
In-Reply-To: <568922@nixpkgs.nixlore.dev>
References: <568922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568922/commits/8285cc4a409d329873af925441f6674230799748
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version check runs $out/bin/aliyun --version from a clean cwd with an
empty environment, so it also catches runtime regressions like the
missing-metadata panic above. HOME is kept because the CLI creates
$HOME/.aliyun on every run.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/al/aliyun-cli/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index 3f72090aef68..04eb63b2b804 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -42,6 +43,14 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   postInstall = ''
     mv $out/bin/main $out/bin/aliyun
   '';
