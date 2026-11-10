From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] misskey: 2026.10.0 -> 2026.10.1
Date: Tue, 10 Nov 2026 05:54:20 +0000
Message-ID: <585931.patch.0819cca85e5f@nixpkgs.nixlore.dev>
In-Reply-To: <585931@nixpkgs.nixlore.dev>
References: <585931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585931/commits/0819cca85e5fe87487f7c7d6beb580d26b79329f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a1cdafcb50d812790d97a5afe99c82a29c46ca6)
---
 pkgs/by-name/mi/misskey/package.nix | 34 +++++++++++++++++++----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 7b14a99046e7..c60a618d1f70 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeWrapper,
@@ -18,32 +18,36 @@
   writeShellScript,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
-  version = "2026.10.0";
+  version = "2026.10.1";
 
   src = fetchFromGitHub {
     owner = "misskey-dev";
     repo = "misskey";
     tag = finalAttrs.version;
-    hash = "sha256-GRJcqCItqQJToxnJGxlTOnBSiaIq8uxQNAFLEW1KJy0=";
+    hash = "sha256-6N2YUs/iw4KCBM8ltjjwxTMJTstNXxNbXWQeZQPUXG0=";
     fetchSubmodules = true;
   };
 
-  # Misskey converts its YAML config to JSON at runtime, which doesn't work
-  # because it tries to write it to the Nix store. As a workaround, hardcode
-  # this to a path which the service can write to until a better solution is
-  # supported, upstream.
-  # https://github.com/misskey-dev/misskey/issues/17075
   postPatch = ''
+    # Misskey converts its YAML config to JSON at runtime, which doesn't work
+    # because it tries to write it to the Nix store. As a workaround, hardcode
+    # this to a path which the service can write to until a better solution is
+    # supported, upstream.
+    # https://github.com/misskey-dev/misskey/issues/17075
     substituteInPlace packages/backend/src/config.ts \
       --replace-fail \
         "resolve(projectBuiltDir, '.config.json')" \
         "resolve('/run/misskey/default.json')"
     substituteInPlace {.,packages/backend}/package.json \
       --replace-fail "pnpm compile-config && " ""
+
+    # Misskey complains about nodejs version being too old https://github.com/misskey-dev/misskey/blob/14554ff2b49d9b1a26d9a1444e783f08eaa29444/packages/backend/package.json#L7
+    substituteInPlace pnpm-workspace.yaml \
+      --replace-fail 'engineStrict: true' 'engineStrict: false'
   '';
 
   nativeBuildInputs = [
@@ -61,12 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
       pname
       version
       src
+      postPatch
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-l19dCv7vid/6rbNLU0fjMAewMgo12JOdqGfN4IVh5DY=";
+    fetcherVersion = 5;
+    hash = "sha256-mZ4fnibh35jpUfR9w+yP6Zg7LQTmDxDqCNQzOXz7Ph0=";
   };
 
+  preBuild = ''
+    # In darwin sandboxed build, scripts will try to call preinstalled sed outside of the sandbox
+    patchShebangs packages/*/node_modules/.bin
+    patchShebangs packages/*/*/node_modules/.bin
+    patchShebangs packages-private/*/node_modules/.bin
+  '';
+
   buildPhase = ''
     runHook preBuild
 
