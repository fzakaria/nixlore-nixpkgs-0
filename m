From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srgn: Add __structuredAttrs and versionCheckHook, add adda as a maintainer
Date: Mon, 09 Nov 2026 06:51:05 +0000
Message-ID: <585284.patch.c373413a1f2b@nixpkgs.nixlore.dev>
In-Reply-To: <585284@nixpkgs.nixlore.dev>
References: <585284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585284/commits/c373413a1f2b08442b46c2ab00a4635eda2fee62
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srgn/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
index ea746d8bb36d..b96a4ed0e837 100644
--- a/pkgs/by-name/sr/srgn/package.nix
+++ b/pkgs/by-name/sr/srgn/package.nix
@@ -4,11 +4,14 @@
   installShellFiles,
   lib,
   stdenv,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "srgn";
   version = "0.14.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "alexpovel";
     repo = "srgn";
@@ -26,10 +29,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Code surgeon for precise text and code transplantation";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ magistau ];
+    maintainers = with lib.maintainers; [
+      adda
+      magistau
+    ];
     mainProgram = "srgn";
     homepage = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/";
     downloadPage = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/releases/tag/${finalAttrs.src.rev}";
