From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rune: add versionCheckHook
Date: Fri, 24 Apr 2026 18:55:35 +0000
Message-ID: <513147.patch.aa8de1459b3a@nixpkgs.nixlore.dev>
In-Reply-To: <513147@nixpkgs.nixlore.dev>
References: <513147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513147/commits/aa8de1459b3a1d3b27efe578916f068fed46fe66
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rune/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ru/rune/package.nix b/pkgs/by-name/ru/rune/package.nix
index 9e9cbc2e9d7e..27e7dbd86679 100644
--- a/pkgs/by-name/ru/rune/package.nix
+++ b/pkgs/by-name/ru/rune/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchCrate,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -21,6 +22,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUNE_VERSION = finalAttrs.version;
   };
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
