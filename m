From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] copilot-language-server: use versionCheckHook
Date: Tue, 04 Aug 2026 06:25:10 +0000
Message-ID: <549036.patch.653c6d832a91@nixpkgs.nixlore.dev>
In-Reply-To: <549036@nixpkgs.nixlore.dev>
References: <549036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549036/commits/653c6d832a9107e8d4f92be2c8a27e9abb67669f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 133cab89c0fe..eb0777388ab4 100644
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
