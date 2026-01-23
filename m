From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bombardier: add nix-update-script
Date: Fri, 23 Jan 2026 11:46:57 +0000
Message-ID: <483044.patch.0e2c8a407f78@nixpkgs.nixlore.dev>
In-Reply-To: <483044@nixpkgs.nixlore.dev>
References: <483044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483044/commits/0e2c8a407f78654439776037a9b39a61f85fdb27
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombardier/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bombardier/package.nix b/pkgs/by-name/bo/bombardier/package.nix
index 652f404e6b8f..a797062c5aca 100644
--- a/pkgs/by-name/bo/bombardier/package.nix
+++ b/pkgs/by-name/bo/bombardier/package.nix
@@ -5,6 +5,7 @@
   testers,
   bombardier,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -37,6 +38,7 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "--version";
 
   passthru.tests = {
+    updateScript = nix-update-script { };
     version = testers.testVersion {
       package = bombardier;
     };
