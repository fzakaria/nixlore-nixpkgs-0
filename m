From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] broot: add updateScript
Date: Sat, 01 Nov 2025 14:21:12 +0000
Message-ID: <457552.patch.07ed8b53437a@nixpkgs.nixlore.dev>
In-Reply-To: <457552@nixpkgs.nixlore.dev>
References: <457552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457552/commits/07ed8b53437adc42b701d21efe794d576f6b0258
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index c58878489e5a..99de7dcd6da9 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -10,6 +10,7 @@
   zlib,
   buildPackages,
   versionCheckHook,
+  nix-update-script,
   withClipboard ? true,
   withTrash ? !stdenv.hostPlatform.isDarwin,
 }:
@@ -81,6 +82,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands";
     homepage = "https://dystroy.org/broot/";
