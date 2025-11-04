From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tsx: add update script
Date: Tue, 04 Nov 2025 13:37:44 +0000
Message-ID: <458471.patch.f1e3951caa29@nixpkgs.nixlore.dev>
In-Reply-To: <458471@nixpkgs.nixlore.dev>
References: <458471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458471/commits/f1e3951caa29d6601e889c2adf66746a4fee4518
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
index bada03964581..81b39b5ea5f6 100644
--- a/pkgs/by-name/ts/tsx/package.nix
+++ b/pkgs/by-name/ts/tsx/package.nix
@@ -7,6 +7,7 @@
   pnpmConfigHook,
   nodejs_22,
   versionCheckHook,
+  nix-update-script,
 }:
 let
   pnpm' = pnpm_10.override { nodejs = nodejs_22; };
@@ -97,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "TypeScript Execute (tsx): The easiest way to run TypeScript in Node.js";
     homepage = "https://tsx.is";
