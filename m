From: "Logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broot: 1.49.1 -> 1.50.0
Date: Sun, 05 Oct 2025 00:02:23 +0000
Message-ID: <448689.patch.c2a263081f41@nixpkgs.nixlore.dev>
In-Reply-To: <448689@nixpkgs.nixlore.dev>
References: <448689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448689/commits/c2a263081f4121d440256975039bd2eadb56489c
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update version to 1.50.0
- Update src and cargoHash for new version
- Remove 'trash' buildFeature as it's no longer available
- Remove 'withTrash' parameter as trash functionality is now platform-dependent
---
 pkgs/by-name/br/broot/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 8c102074681b..9a1af4e8aa83 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -11,21 +11,20 @@
   buildPackages,
   versionCheckHook,
   withClipboard ? true,
-  withTrash ? !stdenv.hostPlatform.isDarwin,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "broot";
-  version = "1.49.1";
+  version = "1.50.0";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "broot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zDy494qIoo4r+oCnrMvYSetmqsWCWfS5PAVlp8sU8Zk=";
+    hash = "sha256-izNuTXteNtoliDqfssEICUx3ynTBGoT6a7Ux2n+2cRo=";
   };
 
-  cargoHash = "sha256-zHvfZAsEoCtdxtFP7yqrC9t49UIMji2qTm+I1bhu63A=";
+  cargoHash = "sha256-ZwooHnQ2ZQigfMOYhEzMEJA2GrfHe4U8COtiblnFcOA=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -40,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zlib
   ];
 
-  buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
+  buildFeatures = lib.optionals withClipboard [ "clipboard" ];
 
   env.RUSTONIG_SYSTEM_LIBONIG = true;
 
