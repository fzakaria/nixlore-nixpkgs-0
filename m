From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.3.0 -> 2.4.1
Date: Mon, 23 Nov 2026 13:50:22 +0000
Message-ID: <592133.patch.52d40b93d620@nixpkgs.nixlore.dev>
In-Reply-To: <592133@nixpkgs.nixlore.dev>
References: <592133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592133/commits/52d40b93d6203b8ffc5ecb21da5ac50739ee16cc
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/opencode/compare/v2.3.0...v2.4.1

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.4.1

opencode-desktop: fix build on aarch64-darwin

The new electronFuses config makes @electron/fuses spawn `codesign`,
which the Darwin builders' sandbox blocks. Disable the ad-hoc re-signing;
postFixup signs the app with rcodesign.
---
 pkgs/by-name/op/opencode-desktop/package.nix | 3 +++
 pkgs/by-name/op/opencode/package.nix         | 8 ++++----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 944e9d20a604..bbc96ec82d56 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -47,6 +47,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
       substituteInPlace packages/desktop/script/utils.ts \
         --replace-fail 'await $`codesign --force --sign - ''${dest}`' 'true'
+      # postFixup signs with rcodesign; codesign is unavailable in the sandbox.
+      substituteInPlace packages/desktop/electron-builder.config.ts \
+        --replace-fail 'resetAdHocDarwinSignature: true' 'resetAdHocDarwinSignature: false'
     ''
     + lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
       substituteInPlace \
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9e65497b68aa..a400da3d8fa4 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -79,9 +79,9 @@ let
 
       outputHash =
         if stdenv.hostPlatform.isLinux then
-          "sha256-zaRjXditlZ8C741SeBv8n0ChlfYFrD/l0fKcuo2dxrI="
+          "sha256-4PJINKZ1f5syNHT3xGezCX78GECIiCgKZG8BXm0Ethw="
         else if stdenv.hostPlatform.isDarwin then
-          "sha256-LVqM4EJpSYmAFOJpyXwj0YySJx/ip2aXR8SrufVOHtE="
+          "sha256-nhJXzJ6Q8UNz10goMO2qwRxRl+72qzndacuL4WJNgNQ="
         else
           throw "Unsupported platform";
       outputHashMode = "recursive";
@@ -89,7 +89,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.3.0";
+  version = "2.4.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7vw0TcaFsMN+XbZoU1gwHE1r8ppPPK0CTQqPbVQozT8=";
+    hash = "sha256-0bgTMqKMooQZ2MO8O64uvp/XI0NluBvmxR+wKXMUScI=";
   };
 
   postPatch =
