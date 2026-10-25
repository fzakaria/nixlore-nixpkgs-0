From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brutus: 1.9.0 -> 1.15.0
Date: Sun, 25 Oct 2026 01:04:51 +0000
Message-ID: <578582.patch.b6b92be802d2@nixpkgs.nixlore.dev>
In-Reply-To: <578582@nixpkgs.nixlore.dev>
References: <578582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578582/commits/b6b92be802d2d8f36dfb8a7e8bd5b49694ce394c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/praetorian-inc/brutus/releases/tag/vv1.15.0
---
 pkgs/by-name/br/brutus/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brutus/package.nix b/pkgs/by-name/br/brutus/package.nix
index 2dfd3ddc15d8..73df4f208a21 100644
--- a/pkgs/by-name/br/brutus/package.nix
+++ b/pkgs/by-name/br/brutus/package.nix
@@ -3,21 +3,22 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "brutus";
-  version = "1.9.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "brutus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tHTgKeQ37DsrrucrI8ZfgvdGy8Xrqs1RtOt/GLrmOk0=";
+    hash = "sha256-pTDTme0jPf3yy6Yds46bDhVWZhUiB4drTUbA+ywouNA=";
   };
 
-  vendorHash = "sha256-scgSyLQvkTzG5bdW56bPO4raE+rLULHxOaFCu+DjyEE=";
+  vendorHash = "sha256-Z0W3lLYGeacKf+mcqRcab06+8fFKoHDDzXomDRYB1pg=";
 
   ldflags = [
     "-s"
@@ -34,9 +35,18 @@ buildGoModule (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  preCheck = ''
+    # Tests require network access
+    substituteInPlace pkg/enum/google/google_test.go \
+      --replace-fail "TestCheckAccount_SendsBrowserUserAgent" "Skip_TestCheckAccount_SendsBrowserUserAgent"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Credential testing tool for multiple services";
     homepage = "https://github.com/praetorian-inc/brutus";
+    changelog = "https://github.com/praetorian-inc/brutus/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "brutus";
