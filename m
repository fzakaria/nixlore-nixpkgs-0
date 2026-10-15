From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] typical: adopt
Date: Thu, 15 Oct 2026 12:53:27 +0000
Message-ID: <574445.patch.9e8155daf387@nixpkgs.nixlore.dev>
In-Reply-To: <574445@nixpkgs.nixlore.dev>
References: <574445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574445/commits/9e8155daf38733dabd58b29ff4cbf8155264d6ec
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adopt the package as part of #458096. Add novalkun to maintainers and wire up nix-update-script.

Assisted-by: opencode (deepseek-flash)
(cherry picked from commit 64b0a4027d9f0c367afae3804d81c06093c07b11)
---
 pkgs/by-name/ty/typical/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typical/package.nix b/pkgs/by-name/ty/typical/package.nix
index 450b53ef0b87..6e91fa33e626 100644
--- a/pkgs/by-name/ty/typical/package.nix
+++ b/pkgs/by-name/ty/typical/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   stdenv,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -39,12 +40,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Data interchange with algebraic data types";
     mainProgram = "typical";
     homepage = "https://github.com/stepchowfun/typical";
     changelog = "https://github.com/stepchowfun/typical/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ novalkun ];
   };
 })
