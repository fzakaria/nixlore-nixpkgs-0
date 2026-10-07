From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dix: use system `sqlite`
Date: Wed, 07 Oct 2026 08:54:24 +0000
Message-ID: <571222.patch.6a57b25c7784@nixpkgs.nixlore.dev>
In-Reply-To: <571222@nixpkgs.nixlore.dev>
References: <571222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571222/commits/6a57b25c77840c07b97032cfce6e276c1c025853
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dix/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
index 4679ba104917..9a63d252a5df 100644
--- a/pkgs/by-name/di/dix/package.nix
+++ b/pkgs/by-name/di/dix/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  sqlite,
   nix-update-script,
   versionCheckHook,
 }:
@@ -20,9 +21,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-m2jRDMjZTJHKbe0Ep76SFT3tV1xytThvaRAt6A0CF3A=";
 
+  buildInputs = [ sqlite ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = 1;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
