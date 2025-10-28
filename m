From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-job: 0.3.0 -> 0.4.0
Date: Tue, 28 Oct 2025 22:07:04 +0000
Message-ID: <456596.patch.4fe84f18c844@nixpkgs.nixlore.dev>
In-Reply-To: <456596@nixpkgs.nixlore.dev>
References: <456596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456596/commits/4fe84f18c844575f5570e10c3f1b4e58995f5136
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://app.radicle.xyz/nodes/iris.radicle.xyz/rad:z2UcCU1LgMshWvXj6hXSDDrwB8q8M/tree/CHANGELOG.md
(cherry picked from commit 0b9949e9298d705b88d830e8a5eab1c9d0ff26b6)
---
 pkgs/by-name/ra/radicle-job/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-job/package.nix b/pkgs/by-name/ra/radicle-job/package.nix
index e479ae276bc0..8d168b207f32 100644
--- a/pkgs/by-name/ra/radicle-job/package.nix
+++ b/pkgs/by-name/ra/radicle-job/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromRadicle,
-  fetchRadiclePatch,
   radicle-node,
   gitMinimal,
   versionCheckHook,
@@ -10,25 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-job";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromRadicle {
     seed = "iris.radicle.xyz";
     repo = "z2UcCU1LgMshWvXj6hXSDDrwB8q8M";
     tag = "releases/v${finalAttrs.version}";
-    hash = "sha256-6UrkKyIdSM5lSYNF/A3xIf3FGiM2pB/5s7F49jtn0KE=";
+    hash = "sha256-EGNs0IOJSp5SMJ3tdGCxIAN6hvVFwWWUmXoB914jw3k=";
   };
 
-  patches = [
-    # https://app.radicle.xyz/nodes/rosa.radicle.xyz/rad:z2UcCU1LgMshWvXj6hXSDDrwB8q8M/patches/dac4fef89d07fe609dd5d3d75ea57f76f1cca3dc
-    (fetchRadiclePatch {
-      inherit (finalAttrs.src) seed repo;
-      revision = "dac4fef89d07fe609dd5d3d75ea57f76f1cca3dc";
-      hash = "sha256-oFUkiBIqAa/DWqlTZw0LzHbgK/uhWik8qbRcGcGpkDY=";
-    })
-  ];
-
-  cargoHash = "sha256-5GjLqs4ol7lUE96KwtE7W3lxL9H/A/0yDpiMDiLQDeY=";
+  cargoHash = "sha256-+DD2cGfxN0rmFhCazEuRiv3JfLXIC4FjaYHmugCmk+g=";
 
   nativeCheckInputs = [
     radicle-node
