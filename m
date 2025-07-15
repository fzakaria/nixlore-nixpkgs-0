From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-authentication-service: add version check hook
Date: Tue, 15 Jul 2025 21:21:42 +0000
Message-ID: <425579.patch.57e67726df9b@nixpkgs.nixlore.dev>
In-Reply-To: <425579@nixpkgs.nixlore.dev>
References: <425579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425579/commits/57e67726df9b45f943054595bfac63ee3612f37f
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index eb2f6904a3c0..b2c82cbf283c 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -12,6 +12,8 @@
   stdenv,
   open-policy-agent,
   cctools,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -83,6 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r translations   "$out/share/$pname/translations"
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OAuth2.0 + OpenID Provider for Matrix Homeservers";
     homepage = "https://github.com/element-hq/matrix-authentication-service";
