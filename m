From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] copilot-language-server: use versionCheckHook
Date: Wed, 05 Aug 2026 05:06:00 +0000
Message-ID: <549390.patch.6ac91e6be910@nixpkgs.nixlore.dev>
In-Reply-To: <549390@nixpkgs.nixlore.dev>
References: <549390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549390/commits/6ac91e6be910e94a48ab9f5687fa207c69d0c620
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 653c6d832a9107e8d4f92be2c8a27e9abb67669f)
---
 pkgs/by-name/co/copilot-language-server/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 62674bc12924..337854c59a03 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -5,8 +5,8 @@
   fetchzip,
   nix-update-script,
   nodejs-slim,
-
-  testers,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 let
   inherit (stdenvNoCC.hostPlatform.node) arch platform;
@@ -54,9 +54,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  # uv_os_homedir returned ENOENT (no such file or directory)
+  versionCheckKeepEnvironment = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ "HOME" ];
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
   };
 
   meta = {
