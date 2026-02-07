From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.19.3 -> 0.19.6
Date: Sat, 07 Feb 2026 16:20:12 +0000
Message-ID: <487997.patch.e97a1a7e32c1@nixpkgs.nixlore.dev>
In-Reply-To: <487997@nixpkgs.nixlore.dev>
References: <487997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487997/commits/e97a1a7e32c14fec971996ed186138f1f5b441a8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/vicinaehq/vicinae/releases/tag/v0.19.6

Version 0.19.4 was the initial release of these same changes, but
v0.19.5 reverted it due to a packaging issue. v0.19.6 is the re-release.
---
 pkgs/by-name/vi/vicinae/package.nix | 16 ++++++++--------
 pkgs/by-name/vi/vicinae/update.sh   |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 2402abf35606..2600f51bfc7e 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -16,28 +16,28 @@
   pkg-config,
   protobuf,
   qt6,
-  gcc15Stdenv,
+  stdenv,
   wayland,
   libxml2,
 }:
-gcc15Stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.19.3";
+  version = "0.19.6";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x/WIhul+slaDhW8PvcHpa/FElraGCWfFvgT7Xgw1Hbo=";
+    hash = "sha256-ZS3WnNMOuH/h7aKno2aDGvfs96nItfVJB/HHDwJfODQ=";
   };
 
   apiDeps = fetchNpmDeps {
-    src = "${finalAttrs.src}/typescript/api";
+    src = "${finalAttrs.src}/src/typescript/api";
     hash = "sha256-UsTpMR23UQBRseRo33nbT6z/UCjZByryWfn2AQSgm6U=";
   };
 
   extensionManagerDeps = fetchNpmDeps {
-    src = "${finalAttrs.src}/typescript/extension-manager";
+    src = "${finalAttrs.src}/src/typescript/extension-manager";
     hash = "sha256-wl8FDFB6Vl1zD0/s2EbU6l1KX4rwUW6dOZof4ebMMO8=";
   };
 
@@ -84,8 +84,8 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     local postPatchHooks=()
     source ${npmHooks.npmConfigHook}/nix-support/setup-hook
-    npmRoot=typescript/api npmDeps=${finalAttrs.apiDeps} npmConfigHook
-    npmRoot=typescript/extension-manager npmDeps=${finalAttrs.extensionManagerDeps} npmConfigHook
+    npmRoot=src/typescript/api npmDeps=${finalAttrs.apiDeps} npmConfigHook
+    npmRoot=src/typescript/extension-manager npmDeps=${finalAttrs.extensionManagerDeps} npmConfigHook
   '';
 
   qtWrapperArgs = [
diff --git a/pkgs/by-name/vi/vicinae/update.sh b/pkgs/by-name/vi/vicinae/update.sh
index 4a996c92a94d..5819a8cbf5f9 100755
--- a/pkgs/by-name/vi/vicinae/update.sh
+++ b/pkgs/by-name/vi/vicinae/update.sh
@@ -12,8 +12,8 @@ if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
 fi
 
 pushd "$(mktemp -d)"
-curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/typescript/api/package-lock.json" -o api-package-lock.json
-curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/typescript/extension-manager/package-lock.json" -o extension-manager-package-lock.json
+curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/src/typescript/api/package-lock.json" -o api-package-lock.json
+curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/src/typescript/extension-manager/package-lock.json" -o extension-manager-package-lock.json
 newApiDepsHash=$(prefetch-npm-deps api-package-lock.json)
 newExtensionManagerDepsHash=$(prefetch-npm-deps extension-manager-package-lock.json)
 popd
