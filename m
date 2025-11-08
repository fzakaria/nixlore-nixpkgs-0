From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: 1.9.1 -> 1.10
Date: Sat, 08 Nov 2025 14:46:16 +0000
Message-ID: <459771.patch.98674296a3d1@nixpkgs.nixlore.dev>
In-Reply-To: <459771@nixpkgs.nixlore.dev>
References: <459771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459771/commits/98674296a3d18a0f1f61b8e27de2813bb0924b8b
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index f4b97b07c5f5..9baa9d1633dc 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -3,10 +3,11 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   installShellFiles,
-  rustPlatform,
+  rustPackages_1_89,
   testers,
   cachix,
   nixVersions,
+  gitMinimal,
   openssl,
   dbus,
   pkg-config,
@@ -15,7 +16,7 @@
 }:
 
 let
-  version = "1.9.1";
+  version = "1.10";
   devenvNixVersion = "2.30.4";
 
   devenv_nix =
@@ -34,7 +35,7 @@ let
         __intentionallyOverridingVersion = true;
       });
 in
-rustPlatform.buildRustPackage {
+rustPackages_1_89.rustPlatform.buildRustPackage {
   pname = "devenv";
   inherit version;
 
@@ -42,10 +43,10 @@ rustPlatform.buildRustPackage {
     owner = "cachix";
     repo = "devenv";
     tag = "v${version}";
-    hash = "sha256-v86pQGIWHJPkRryglJSXOp0aEoU6ZtURuURsXLqfqSE=";
+    hash = "sha256-rsb+6Wca43guzLL4Czoc89L394ZW9JZF2MShxaz2Sx4=";
   };
 
-  cargoHash = "sha256-41VmzZvoRd2pL5/o6apHztpS2XrL4HGPIJPBkUbPL1I=";
+  cargoHash = "sha256-Wt47YdBEtFXQACk1ByDwQyXzHU4/nGVQKY7gaZeQrQ4=";
 
   buildAndTestSubdir = "devenv";
 
@@ -60,6 +61,16 @@ rustPlatform.buildRustPackage {
     dbus
   ];
 
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  preCheck = ''
+    git init
+    git config user.email "test@example.com"
+    git config user.name "Test User"
+  '';
+
   postInstall =
     let
       setDefaultLocaleArchive = lib.optionalString (glibcLocalesUtf8 != null) ''
