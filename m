From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lux-cli,luaPackages.lux-lua}: use system libs
Date: Mon, 09 Nov 2026 15:51:35 +0000
Message-ID: <585539.patch.4a1bd727ec5c@nixpkgs.nixlore.dev>
In-Reply-To: <585539@nixpkgs.nixlore.dev>
References: <585539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585539/commits/4a1bd727ec5c64e7a8c2946c8fc4b9481d8bc157
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix      |  4 ++++
 pkgs/development/lua-modules/lux-lua.nix | 22 ++++++----------------
 2 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index d1a9cd9707f6..9d56d8bb7c0a 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -6,6 +6,7 @@
   gpgme,
   installShellFiles,
   lib,
+  libgit2,
   libgpg-error,
   lua5_5,
   makeWrapper,
@@ -15,6 +16,7 @@
   pkg-config,
   rustPlatform,
   versionCheckHook,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
@@ -48,8 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     gnupg
     gpgme
+    libgit2
     libgpg-error
     openssl
+    zstd
   ];
 
   env = {
diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
index 74905597050d..c444dbd7d37c 100644
--- a/pkgs/development/lua-modules/lux-lua.nix
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -1,13 +1,9 @@
 {
-  gnupg,
-  gpgme,
   isLuaJIT,
   lib,
-  libgpg-error,
   lua,
   lux-cli,
   nix,
-  openssl,
   perl,
   pkg-config,
   rustPlatform,
@@ -24,28 +20,22 @@ toLuaModule (
   rustPlatform.buildRustPackage rec {
     pname = "lux-lua";
 
-    version = lux-cli.version;
-
-    src = lux-cli.src;
+    inherit (lux-cli)
+      version
+      src
+      cargoHash
+      buildInputs
+      ;
 
     buildAndTestSubdir = "lux-lua";
     buildNoDefaultFeatures = true;
     buildFeatures = [ luaFeature ];
 
-    cargoHash = lux-cli.cargoHash;
-
     nativeBuildInputs = [
       perl
       pkg-config
     ];
 
-    buildInputs = [
-      gnupg
-      gpgme
-      libgpg-error
-      openssl
-    ];
-
     propagatedBuildInputs = [
       lua
     ];
