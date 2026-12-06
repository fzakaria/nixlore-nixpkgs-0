From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.4.4 -> 2.4.5
Date: Sun, 06 Dec 2026 13:56:46 +0000
Message-ID: <598317.patch.01f93ed4d3d6@nixpkgs.nixlore.dev>
In-Reply-To: <598317@nixpkgs.nixlore.dev>
References: <598317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598317/commits/01f93ed4d3d655acf8f1124ac3b7668b63d05ca4
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.4.5
Diff: https://github.com/anomalyco/opencode/compare/v2.4.4...v2.4.5
---
 pkgs/by-name/op/opencode/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index d5608f2cafe8..1cd43ff5c2d3 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.4.4";
+  version = "2.4.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EmFXHFviCxOLNTcOCof6dlLUsSCjni2cu1Ecf21TR5g=";
+    hash = "sha256-PnQXm5mhKi014TBzIMDoiueihZO8Sk7FoP2S3Vlqk44=";
   };
 
   postPatch =
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-y19IvIqn+hOXavpWOqoYH7v9nMOAesw4vLFhaF2anzw=";
+    hash = "sha256-7AST5zFsGU56SrbnHFiynNE1qPffuaKItPpu44npGUU=";
   };
 
   nativeBuildInputs = [
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     cd ./packages/cli
-    bun --bun ./script/build.ts --single --skip-install
+    bun --bun ./script/build.ts --single --skip-install --skip-ripgrep
     bun --bun ./script/schema.ts cli.json
     bun --bun ../schema/script/config-schema.ts config.json
 
