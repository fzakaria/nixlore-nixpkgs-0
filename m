From: "NilaTheDragon" <nilathedragon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-rush: init at 5.178.0
Date: Wed, 29 Jul 2026 17:37:59 +0000
Message-ID: <547154.patch.d08b2c1d9c00@nixpkgs.nixlore.dev>
In-Reply-To: <547154@nixpkgs.nixlore.dev>
References: <547154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547154/commits/d08b2c1d9c00bcbc35073c065012346ff4a432e7
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-rush/package.nix | 121 +++++++++++++++++++++
 pkgs/by-name/mi/microsoft-rush/update.sh   |   8 ++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/mi/microsoft-rush/package.nix
 create mode 100755 pkgs/by-name/mi/microsoft-rush/update.sh

diff --git a/pkgs/by-name/mi/microsoft-rush/package.nix b/pkgs/by-name/mi/microsoft-rush/package.nix
new file mode 100644
index 000000000000..b569137f2e27
--- /dev/null
+++ b/pkgs/by-name/mi/microsoft-rush/package.nix
@@ -0,0 +1,121 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+  makeWrapper,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  stdenv,
+  testers,
+  yq,
+}:
+
+let
+  pnpm = pnpm_10;
+  rushWorkspace = "@microsoft/rush...";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "microsoft-rush";
+  version = "5.178.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "rushstack";
+    tag = "@microsoft/rush_v${finalAttrs.version}";
+    hash = "sha256-e3M/wbdstVUZR0ShEHO7Bemz2BYHZn7tIIZP33UrRu8=";
+  };
+
+  # We have to patch some files to build rush with pnpm,
+  # as the repo is designed to be built with rush itself
+  postPatch = ''
+    # Rush usually places the pnpm lock file in a subdirectory (common/temp/default),
+    # but we need it at the root of the workspace
+    #
+    # But for this to work, we need to patch a few things:
+    # - We remove rush-specific overrides and checksums
+    # - We set injectWorkspacePackages to true to avoid ERR_PNPM_LOCKFILE_CONFIG_MISMATCH
+    # - We adjust the importer paths be relative to the root of the workspace instead of the common/temp/default subdirectory
+    ${lib.getExe yq} -y '
+      del(.overrides, .packageExtensionsChecksum, .pnpmfileChecksum)
+      | .settings.injectWorkspacePackages = true
+      | .importers |= with_entries(.key |= sub("^\\.\\./\\.\\./\\.\\./"; ""))
+    ' common/config/subspaces/default/pnpm-lock.yaml > pnpm-lock.yaml
+
+    # Since rush doesn't provide a committed pnpm workspace file, we synthesize one from the pnpm lock file
+    ${lib.getExe yq} -y \
+      '{ packages: (.importers | keys | map(select(. != "."))) }' \
+      pnpm-lock.yaml > pnpm-workspace.yaml
+  '';
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      postPatch
+      env
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-3zRdVvJQTT7jBaOm4SdM76LmikjaTjVCkZXZK+MFf7A=";
+  };
+
+  pnpmWorkspaces = [ rushWorkspace ];
+
+  env = {
+    npm_config_auto_install_peers = "false";
+    npm_config_inject_workspace_packages = "true";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter '${rushWorkspace}' --recursive --if-present run _phase:lite-build
+    pnpm --filter '${rushWorkspace}' --recursive --if-present run _phase:build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pnpm --filter @microsoft/rush deploy --prod --offline "$out/libexec/microsoft-rush"
+
+    for command in rush rush-pnpm rushx; do
+      makeWrapper ${nodejs}/bin/node "$out/bin/$command" \
+        --add-flags "$out/libexec/microsoft-rush/bin/$command"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      inherit (finalAttrs) version;
+      command = "HOME=$TMPDIR rush --help";
+    };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Scalable monorepo manager for the web";
+    homepage = "https://rushjs.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nilathedragon ];
+    inherit (nodejs.meta) platforms;
+    mainProgram = "rush";
+  };
+})
diff --git a/pkgs/by-name/mi/microsoft-rush/update.sh b/pkgs/by-name/mi/microsoft-rush/update.sh
new file mode 100755
index 000000000000..50340675c57c
--- /dev/null
+++ b/pkgs/by-name/mi/microsoft-rush/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update nodejs
+# shellcheck shell=bash
+
+set -euo pipefail
+
+version="$(npm view @microsoft/rush version)"
+nix-update "$UPDATE_NIX_ATTR_PATH" --version "$version" --build --test
