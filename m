From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] happy-coder: migrate to pnpm monorepo source
Date: Sat, 21 Feb 2026 03:13:31 +0000
Message-ID: <492656.patch.e6232fdb1135@nixpkgs.nixlore.dev>
In-Reply-To: <492656@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656/commits/e6232fdb1135e38daf200500dba2dc9e00de4d9d
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/happy-coder/package.nix | 108 ++++++++++++++++--------
 1 file changed, 75 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ha/happy-coder/package.nix b/pkgs/by-name/ha/happy-coder/package.nix
index 1c412a51a033..89e2d5efdcf5 100644
--- a/pkgs/by-name/ha/happy-coder/package.nix
+++ b/pkgs/by-name/ha/happy-coder/package.nix
@@ -2,58 +2,100 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  yarnInstallHook,
+  fetchPnpmDeps,
+  pnpm_10,
+  pnpmConfigHook,
   nodejs,
-  makeWrapper,
+  makeBinaryWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "happy-coder";
-  version = "0.11.2";
+  version = "1.1.6-unstable-2026-04-17";
 
   src = fetchFromGitHub {
     owner = "slopus";
-    repo = "happy-cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WKzbpxHqE3Dxqy/PDj51tM9+Wl2Pallfrc5UU2MxNn8=";
+    repo = "happy";
+    rev = "c8c389f7e6ded2d02e65775884aeea53408fee97";
+    hash = "sha256-YoXslJyNvg5ZNnYWmwyJWWIz0q84+au8UNaZ/K69pFY=";
   };
 
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-3/qcbCJ+Iwc+9zPCHKsCv05QZHPUp0it+QR3z7m+ssw=";
+  pnpmWorkspaces = [ "happy..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-sWRISfCsWQslNhucMiRhIf8ncU4OFaOYOrcc/1ATI98=";
   };
 
   nativeBuildInputs = [
     nodejs
-    yarnConfigHook
-    yarnBuildHook
-    yarnInstallHook
-    makeWrapper
+    pnpmConfigHook
+    pnpm_10
+    makeBinaryWrapper
   ];
 
-  # Currently `happy` requires `node` to start its daemon
-  postInstall = ''
-    wrapProgram $out/bin/happy \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          nodejs
-        ]
-      }
-    wrapProgram $out/bin/happy-mcp \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          nodejs
-        ]
-      }
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter happy... build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    local packageOut="$out/lib/node_modules/happy-coder"
+    mkdir -p "$packageOut/node_modules/@slopus/happy-wire"
+    mkdir -p "$out/bin"
+
+    # Reinstall the filtered workspace in production mode so the copied
+    # runtime tree only contains dependencies needed by the CLI package.
+    rm -rf node_modules packages/happy-cli/node_modules packages/happy-wire/node_modules
+    pnpm install --offline --prod --ignore-scripts --frozen-lockfile --filter happy...
+
+    cp -r packages/happy-cli/dist "$packageOut/dist"
+    cp -r packages/happy-cli/bin "$packageOut/bin"
+    cp -r packages/happy-cli/scripts "$packageOut/scripts"
+    cp -r packages/happy-cli/tools "$packageOut/tools"
+    cp packages/happy-cli/package.json "$packageOut/package.json"
+
+    cp -r node_modules/. "$packageOut/node_modules/"
+
+    cp -r packages/happy-wire/dist "$packageOut/node_modules/@slopus/happy-wire/dist"
+    cp packages/happy-wire/package.json "$packageOut/node_modules/@slopus/happy-wire/package.json"
+    if [ -f packages/happy-wire/README.md ]; then
+      cp packages/happy-wire/README.md "$packageOut/node_modules/@slopus/happy-wire/README.md"
+    fi
+
+    patchShebangs "$packageOut/bin" "$packageOut/scripts"
+    node "$packageOut/scripts/unpack-tools.cjs"
+
+    makeBinaryWrapper ${lib.getExe nodejs} "$out/bin/happy" \
+      --add-flags "--no-warnings" \
+      --add-flags "--no-deprecation" \
+      --add-flags "$packageOut/bin/happy.mjs"
+
+    makeBinaryWrapper ${lib.getExe nodejs} "$out/bin/happy-mcp" \
+      --add-flags "--no-warnings" \
+      --add-flags "--no-deprecation" \
+      --add-flags "$packageOut/bin/happy-mcp.mjs"
+
+    runHook postInstall
   '';
 
   meta = {
-    description = "Mobile and web client wrapper for Claude Code and Codex with end-to-end encryption";
-    homepage = "https://github.com/slopus/happy-cli";
-    changelog = "https://github.com/slopus/happy-cli/releases/tag/v${finalAttrs.version}";
+    description = "Mobile and web client for Claude Code and Codex";
+    homepage = "https://happy.engineering";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ onsails ];
     mainProgram = "happy";
