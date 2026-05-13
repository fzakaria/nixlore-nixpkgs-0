From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lemurs: drop configurable runtime PATH based dependencies
Date: Wed, 13 May 2026 20:53:50 +0000
Message-ID: <519912.patch.23e8d1c11c44@nixpkgs.nixlore.dev>
In-Reply-To: <519912@nixpkgs.nixlore.dev>
References: <519912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519912/commits/23e8d1c11c4435dc027d24c2d73e2968333e442b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemurs/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
index aecef0a5ad67..4417f762fe16 100644
--- a/pkgs/by-name/le/lemurs/package.nix
+++ b/pkgs/by-name/le/lemurs/package.nix
@@ -1,10 +1,8 @@
 {
   fetchFromGitHub,
   lib,
-  bash,
   linux-pam,
   rustPlatform,
-  systemdMinimal,
   versionCheckHook,
   nixosTests,
 }:
@@ -22,9 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-XoGtIHYCGXNuwnpDTU7NbZAs6rCO+69CAG89VCv9aAc=";
 
   buildInputs = [
-    bash
     linux-pam
-    systemdMinimal
   ];
 
   postInstall = ''
