From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tomb: use `versionCheckHook`
Date: Thu, 25 Sep 2025 20:23:11 +0000
Message-ID: <446148.patch.0c6a587b9e8e@nixpkgs.nixlore.dev>
In-Reply-To: <446148@nixpkgs.nixlore.dev>
References: <446148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446148/commits/0c6a587b9e8e77d8e866d1ad232559cdf39594ed
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomb/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
index 4af247624d18..aea8b2922474 100644
--- a/pkgs/by-name/to/tomb/package.nix
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -17,8 +17,8 @@
   nix-update-script,
   pinentry,
   stdenvNoCC,
-  testers,
   util-linux,
+  versionCheckHook,
   zsh,
 }:
 
@@ -80,11 +80,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
   passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "tomb -v";
-    };
     updateScript = nix-update-script { };
   };
 
