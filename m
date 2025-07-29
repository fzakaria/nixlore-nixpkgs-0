From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] tokei: add nix-update-script
Date: Tue, 29 Jul 2025 17:01:48 +0000
Message-ID: <429408.patch.f9d9343c879f@nixpkgs.nixlore.dev>
In-Reply-To: <429408@nixpkgs.nixlore.dev>
References: <429408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429408/commits/f9d9343c879f21e5413f593ff4f8059ecc6cafc3
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 732bec3fe4cde6d1702227e029f6c143f3e11add)
---
 pkgs/by-name/to/tokei/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index d6556bde3efa..e98d62f1f44f 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -7,6 +7,7 @@
   libiconv,
   zlib,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -42,6 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+
   meta = {
     description = "Count your code, quickly";
     longDescription = ''
