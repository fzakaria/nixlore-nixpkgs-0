From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bentopdf: add passthru.updateScript
Date: Thu, 09 Jul 2026 23:59:29 +0000
Message-ID: <540147.patch.e67e863b4210@nixpkgs.nixlore.dev>
In-Reply-To: <540147@nixpkgs.nixlore.dev>
References: <540147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540147/commits/e67e863b42102e34696341103c1e25d10f05109f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
index a8f8afa3b938..5054b1076431 100644
--- a/pkgs/by-name/be/bentopdf/package.nix
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
   nixosTests,
   simpleMode ? true,
 }:
@@ -35,8 +36,11 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    inherit (nixosTests.bentopdf) caddy nginx;
+  passthru = {
+    tests = {
+      inherit (nixosTests.bentopdf) caddy nginx;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
