From: "DrymarchonShaun" <DrymarchonShaun@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamma-launcher: fix broken version check due to unset $HOME
Date: Wed, 25 Mar 2026 19:07:51 +0000
Message-ID: <503471.patch.69e2ddffc97c@nixpkgs.nixlore.dev>
In-Reply-To: <503471@nixpkgs.nixlore.dev>
References: <503471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503471/commits/69e2ddffc97c387dce7d5c1cb98a081b8af085ca
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamma-launcher/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
index 03cba4cc5af9..0f13de6e90f3 100644
--- a/pkgs/by-name/ga/gamma-launcher/package.nix
+++ b/pkgs/by-name/ga/gamma-launcher/package.nix
@@ -4,6 +4,7 @@
   _7zz,
   fetchFromGitHub,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   runCommand,
 }:
 
@@ -40,7 +41,11 @@ python3Packages.buildPythonApplication rec {
     tqdm
   ];
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
   doInstallCheck = true;
 
   postFixup = ''
