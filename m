From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eza: modernize
Date: Sat, 16 May 2026 08:03:53 +0000
Message-ID: <520746.patch.9c0002a65632@nixpkgs.nixlore.dev>
In-Reply-To: <520746@nixpkgs.nixlore.dev>
References: <520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520746/commits/9c0002a6563256317002ea8cda5692d3ca4489a1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add versionCheckHook, structuredAttrs

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ez/eza/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index 19293a765010..2bbc21ac8708 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   zlib,
   installShellFiles,
+  versionCheckHook,
   # once eza upstream gets support for setting up a compatibility symlink for exa, we should change
   # the handling here from postInstall to passing the required argument to the builder.
   exaAlias ? true,
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eza";
   version = "0.23.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "eza-community";
     repo = "eza";
@@ -57,6 +60,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ln -s eza $out/bin/exa
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Modern, maintained replacement for ls";
     longDescription = ''
