From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: switch to npx tsgo to avoid version mismatch
Date: Tue, 31 Mar 2026 11:49:24 +0000
Message-ID: <505279.patch.da5f13b42a5c@nixpkgs.nixlore.dev>
In-Reply-To: <505279@nixpkgs.nixlore.dev>
References: <505279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505279/commits/da5f13b42a5c43cc927242c72ea650b147951efd
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent typescript-go updates introduce stricter regex validation
that triggers TS1501 on older ES targets.
This change switches to npx tsgo to maintain compatibility
with the package's existing tsconfig.

Refs:
- https://github.com/badlogic/pi-mono/blob/v0.62.0/package.json#L38
- https://github.com/badlogic/pi-mono/blob/v0.62.0/packages/tui/src/utils.ts#L32-L34
- https://github.com/microsoft/typescript-go/commit/880a9e9cb99d60f689a860af36f4274b78ac535e
---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 1b630f142b59..f7d3a8c958e8 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  typescript-go,
   nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -28,7 +27,6 @@ buildNpmPackage (finalAttrs: {
   npmRebuildFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
-    typescript-go
     makeBinaryWrapper
   ];
 
@@ -39,9 +37,9 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    tsgo -p packages/ai/tsconfig.build.json
-    tsgo -p packages/tui/tsconfig.build.json
-    tsgo -p packages/agent/tsconfig.build.json
+    npx tsgo -p packages/ai/tsconfig.build.json
+    npx tsgo -p packages/tui/tsconfig.build.json
+    npx tsgo -p packages/agent/tsconfig.build.json
     npm run build --workspace=packages/coding-agent
 
     runHook postBuild
