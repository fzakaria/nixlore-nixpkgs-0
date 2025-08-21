From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hyfetch: add versionCheckHook
Date: Thu, 21 Aug 2025 18:30:23 +0000
Message-ID: <435632.patch.8c006871445b@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632/commits/8c006871445bb891737505c70e36fac7af2e9060
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 064a20cad84c..884e0915c70b 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   makeBinaryWrapper,
   pciutils,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -46,6 +47,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "man"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = [ "PATH" ];
+  doInstallCheck = true;
+
   meta = {
     description = "Neofetch with LGBTQ+ pride flags";
     longDescription = ''
