From: "NACAMURA Mitsuhiro" <m15@m15a.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibiman: enable Darwin
Date: Thu, 05 Nov 2026 06:59:44 +0000
Message-ID: <583490.patch.f409b494dcec@nixpkgs.nixlore.dev>
In-Reply-To: <583490@nixpkgs.nixlore.dev>
References: <583490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583490/commits/f409b494dcec9c4103913cc12d2d983c78d446fc
X-GitHub-Login: m15a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibiman/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
index 4b45604bc155..acbfab2f616d 100644
--- a/pkgs/by-name/bi/bibiman/package.nix
+++ b/pkgs/by-name/bi/bibiman/package.nix
@@ -3,6 +3,7 @@
   lib,
   nix-update-script,
   rustPlatform,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -19,9 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-AvbJmo9S0rKZPDzbTsUxEpB7eQPTpl/ShYEu/ANA94I=";
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = lib.optionals (
+    # Error: Operation not permitted (os error 1)
+    !stdenv.hostPlatform.isDarwin
+  ) [ versionCheckHook ];
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
@@ -32,6 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ clementpoiret ];
     mainProgram = "bibiman";
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
   };
 })
