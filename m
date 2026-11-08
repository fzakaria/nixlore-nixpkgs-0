From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] ripunzip: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:07 +0000
Message-ID: <585126.patch.7ed8dd15b7cc@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/7ed8dd15b7cc4abbc8c678d4f925b43e6e186742
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ri/ripunzip/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ri/ripunzip/package.nix b/pkgs/by-name/ri/ripunzip/package.nix
index 4468c4a8253c..f1d72fa2ea87 100644
--- a/pkgs/by-name/ri/ripunzip/package.nix
+++ b/pkgs/by-name/ri/ripunzip/package.nix
@@ -4,25 +4,31 @@
   rustPlatform,
   openssl,
   pkg-config,
+  zstd,
   testers,
   fetchzip,
-  ripunzip,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ripunzip";
   version = "2.0.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "GoogleChrome";
     repo = "ripunzip";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-oujRw/4yKNNqLJLTN4wxaOllSUGMu077YgWZkD0DJ4M=";
   };
 
   cargoHash = "sha256-J6FtaWjeJhbSB1WoAbh6c4DeShPmqGgmh2NTNRS6CUk=";
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
   nativeBuildInputs = [ pkg-config ];
 
   checkFlags = [
@@ -42,16 +48,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.tests = {
     fetchzipWithRipunzip =
-      testers.invalidateFetcherByDrvHash (fetchzip.override { unzip = ripunzip; })
+      testers.invalidateFetcherByDrvHash (fetchzip.override { unzip = finalAttrs.finalPackage; })
         {
           url = "https://github.com/GoogleChrome/ripunzip/archive/cb9caa3ba4b0e27a85e165be64c40f1f6dfcc085.zip";
           hash = "sha256-BoErC5VL3Vpvkx6xJq6J+eUJrBnjVEdTuSo7zh98Jy4=";
         };
-    version = testers.testVersion {
-      package = ripunzip;
-    };
   };
 
   meta = {
