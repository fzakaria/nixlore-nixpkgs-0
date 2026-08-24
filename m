From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtk: cleanup
Date: Mon, 24 Aug 2026 09:54:45 +0000
Message-ID: <556019.patch.9f80ad01a363@nixpkgs.nixlore.dev>
In-Reply-To: <556019@nixpkgs.nixlore.dev>
References: <556019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556019/commits/9f80ad01a363ccd8f4fbc621c08159c83aebf697
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtk/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
index a407e934cc6a..a7e0a0c7aaae 100644
--- a/pkgs/by-name/rt/rtk/package.nix
+++ b/pkgs/by-name/rt/rtk/package.nix
@@ -8,6 +8,7 @@
   gitMinimal,
   writableTmpDirAsHomeHook,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ];
 
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
   postInstall = ''
     wrapProgram $out/bin/rtk \
       --prefix PATH : ${
@@ -52,11 +54,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    # Upstream also publishes `dev-<version>-rc.<n>` prerelease tags.
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "CLI proxy that reduces LLM token consumption by 60-90% on common dev commands";
     homepage = "https://github.com/rtk-ai/rtk";
     changelog = "https://github.com/rtk-ai/rtk/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "rtk";
   };
