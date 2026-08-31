From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghost-cli: 1.29.1 -> 1.32.2
Date: Mon, 31 Aug 2026 16:11:39 +0000
Message-ID: <558460.patch.532235f61570@nixpkgs.nixlore.dev>
In-Reply-To: <558460@nixpkgs.nixlore.dev>
References: <558460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558460/commits/532235f61570e966244eb5d418e9cf0bab05cf70
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-25552 and migrates the package from Yarn to pnpm.

https://redirect.github.com/TryGhost/Ghost-CLI/blob/v1.32.2/CHANGELOG.md

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/gh/ghost-cli/package.nix | 51 +++++++++++++++++++++------
 1 file changed, 41 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
index ecc35cc16542..035321c5efb3 100644
--- a/pkgs/by-name/gh/ghost-cli/package.nix
+++ b/pkgs/by-name/gh/ghost-cli/package.nix
@@ -2,33 +2,64 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnInstallHook,
+  nodejs,
+  pnpm_11,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  npmHooks,
   versionCheckHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ghost-cli";
-  version = "1.29.1";
+  version = "1.32.2";
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "Ghost-CLI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zwm1v5xY3jq5krbGFVmA6qmVsYY5RdMEnHcefzKj6V4=";
+    hash = "sha256-wXdMNREukjp3ozyBOM1JuAvEAcsTf+5mvWPTTNf2+o8=";
   };
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-MpgTPBQ/VCwWzCN/a/y1TJyB6rSjwAIKu/RbBXE6fos=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-u9g/EupJEkgq7vJMh+hkwNXj8d7oD9/5y83x4fJhLII=";
   };
 
   nativeBuildInputs = [
-    yarnConfigHook
-    yarnInstallHook
+    nodejs
+    pnpmConfigHook
+    pnpm_11
+    npmHooks.npmInstallHook
   ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    pnpm exec vitest run \
+      extensions/nginx/test/migrations-spec.js \
+      extensions/nginx/test/extension-spec.js
+
+    runHook postCheck
+  '';
+
+  preInstall = ''
+    CI=true pnpm --ignore-scripts --prod prune
+
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+
+    # Remove build-directory references from pnpm metadata.
+    rm node_modules/{.modules.yaml,.pnpm-workspace-state-v1.json}
+  '';
+
+  # Production dependencies are pruned with pnpm above.
+  dontNpmPrune = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/ghost";
