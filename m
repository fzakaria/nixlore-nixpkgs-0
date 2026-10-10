From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2026-10-04 -> 0-unstable-2026-10-08
Date: Sat, 10 Oct 2026 12:54:24 +0000
Message-ID: <572478.patch.0a9a825ad581@nixpkgs.nixlore.dev>
In-Reply-To: <572478@nixpkgs.nixlore.dev>
References: <572478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572478/commits/0a9a825ad5818ca0d647aee65069fe0b5716b026
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-assisted-by: Claude Opus 5.5
---
 .../continuous-integration/hydra/default.nix         | 12 ++++++++----
 pkgs/by-name/hy/hydra-ad-hoc/package.nix             |  2 +-
 pkgs/by-name/hy/hydra-builder/package.nix            |  2 +-
 pkgs/by-name/hy/hydra-evaluator/package.nix          |  2 +-
 pkgs/by-name/hy/hydra-queue-runner/package.nix       |  2 +-
 pkgs/by-name/hy/hydra-ws/package.nix                 |  2 +-
 pkgs/by-name/hy/hydra/package.nix                    |  6 +++---
 7 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index b15840252cdf..cc5a1a2ed868 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -599,6 +599,11 @@ in
                   Whether builders upload to S3 themselves instead of the queue
                   runner. Requires an S3 remote store as well as substitution on
                   the builders, see {option}`forcedSubstituters`.
+
+                  Presigned URLs stop working when the credentials that signed
+                  them expire. With temporary credentials, such as instance
+                  profiles or STS, uploads can fail before
+                  `presigned-url-expiry` is reached.
                 '';
               };
 
@@ -1264,10 +1269,9 @@ in
         pkgs.jq
         hydra-package # hydra-eval-jobset
       ];
-      restartTriggers = [
-        hydraConf
-        config.environment.etc."hydra/evaluator.toml".source
-      ];
+      # Not `hydra.conf`: only the Perl the evaluator runs reads it, and that
+      # starts afresh for each evaluation.
+      restartTriggers = [ config.environment.etc."hydra/evaluator.toml".source ];
       environment = env // {
         HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-evaluator";
       };
diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
index 4b145d3fca03..9734aadc2b71 100644
--- a/pkgs/by-name/hy/hydra-ad-hoc/package.nix
+++ b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
+  cargoHash = "sha256-Hkf6DS/MUrxqD/xp9mIv0CjbRq2FL3QNGIkZMw8BehY=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index 9897b79d8ddf..ec1a5e6e0cb7 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
+  cargoHash = "sha256-Hkf6DS/MUrxqD/xp9mIv0CjbRq2FL3QNGIkZMw8BehY=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
index 41f22cb466bb..41a551876d1d 100644
--- a/pkgs/by-name/hy/hydra-evaluator/package.nix
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
+  cargoHash = "sha256-Hkf6DS/MUrxqD/xp9mIv0CjbRq2FL3QNGIkZMw8BehY=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-queue-runner/package.nix b/pkgs/by-name/hy/hydra-queue-runner/package.nix
index e9d3ce3bb95f..82a82273c15f 100644
--- a/pkgs/by-name/hy/hydra-queue-runner/package.nix
+++ b/pkgs/by-name/hy/hydra-queue-runner/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
+  cargoHash = "sha256-Hkf6DS/MUrxqD/xp9mIv0CjbRq2FL3QNGIkZMw8BehY=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-ws/package.nix b/pkgs/by-name/hy/hydra-ws/package.nix
index c9a6ceac22ed..dcc283de1ea9 100644
--- a/pkgs/by-name/hy/hydra-ws/package.nix
+++ b/pkgs/by-name/hy/hydra-ws/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-TYFxKCXxe5oCbmjWaaQM98VjInKBgVRr8Ygy+2LKUew=";
+  cargoHash = "sha256-Hkf6DS/MUrxqD/xp9mIv0CjbRq2FL3QNGIkZMw8BehY=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index ec8343f60c20..1ee249927370 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -45,13 +45,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-10-04";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "588f42497842e9c0172067c8156f8d1b1ea691ff";
-    hash = "sha256-GifY4tTG00WPp8RZCFqv/quwuG9rxwuGmTyAUbAgEJ0=";
+    rev = "35d9058fa00edcc9c4a1d3489f929a9cbfc75208";
+    hash = "sha256-or1nAWkxlPbKegdarYmXKjQfNixpxb4Dlrbp2jrUDdk=";
   };
 
   nix-perl = callPackage ./nix-perl.nix {
