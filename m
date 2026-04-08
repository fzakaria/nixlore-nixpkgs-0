From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macmon: add nix-update-script
Date: Wed, 08 Apr 2026 22:53:42 +0000
Message-ID: <508101.patch.3e2ee6a2000a@nixpkgs.nixlore.dev>
In-Reply-To: <508101@nixpkgs.nixlore.dev>
References: <508101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508101/commits/3e2ee6a2000a69fca1d4027735d29f8af16ef507
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to update the package down the line,
especially with the versionCheckHook checking if it compiled correctly!
---
 pkgs/by-name/ma/macmon/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index 87b15ec309e3..516d0971bec4 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Sudoless performance monitoring for Apple Silicon processors";
     homepage = "https://github.com/vladkens/macmon";
