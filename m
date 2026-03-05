From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] safecloset: add nix-update-script
Date: Thu, 05 Mar 2026 17:55:45 +0000
Message-ID: <496952.patch.7d7daff26052@nixpkgs.nixlore.dev>
In-Reply-To: <496952@nixpkgs.nixlore.dev>
References: <496952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496952/commits/7d7daff26052643e598537d307a959d35124edd7
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safecloset/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/safecloset/package.nix b/pkgs/by-name/sa/safecloset/package.nix
index 1418533e5a86..2342db5facee 100644
--- a/pkgs/by-name/sa/safecloset/package.nix
+++ b/pkgs/by-name/sa/safecloset/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   stdenv,
   libxcb,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -13,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "safecloset";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZLAgSD03Qfoz+uGjVJF7vCkV1pUWqw6yG/9+redbQQ8=";
   };
 
@@ -28,10 +30,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=timer::timer_tests::test_timer_reset"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Cross-platform secure TUI secret locker";
     homepage = "https://github.com/Canop/safecloset";
-    changelog = "https://github.com/Canop/safecloset/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/Canop/safecloset/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.progrm_jarvis ];
     mainProgram = "safecloset";
