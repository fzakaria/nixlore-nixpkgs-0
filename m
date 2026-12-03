From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owmods-cli: fix updateScript
Date: Thu, 03 Dec 2026 12:17:24 +0000
Message-ID: <597044.patch.1dec7f050e63@nixpkgs.nixlore.dev>
In-Reply-To: <597044@nixpkgs.nixlore.dev>
References: <597044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597044/commits/1dec7f050e632592d669cc264998014bcfdb9d1d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ow/owmods-cli/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owmods-cli/package.nix b/pkgs/by-name/ow/owmods-cli/package.nix
index a9e05d8747ab..ec5397c56faf 100644
--- a/pkgs/by-name/ow/owmods-cli/package.nix
+++ b/pkgs/by-name/ow/owmods-cli/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ow-mods";
     repo = "ow-mod-man";
-    rev = "cli_v${finalAttrs.version}";
+    tag = "cli_v${finalAttrs.version}";
     hash = "sha256-pl9osDYgCRZGMIp6crIDV1FhzaKO9zFCIGdgZ/O3Ue0=";
   };
 
@@ -54,7 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/${finalAttrs.meta.mainProgram} --prefix PATH : '${mono}/bin'
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^cli_v(.*)$"
+    ];
+  };
 
   meta = {
     description = "CLI version of the mod manager for Outer Wilds Mod Loader";
