From: "Mish Ushakov" <10400064+mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e2b: init at 2.18.2
Date: Mon, 07 Sep 2026 18:55:07 +0000
Message-ID: <560988.patch.5fd7763f2671@nixpkgs.nixlore.dev>
In-Reply-To: <560988@nixpkgs.nixlore.dev>
References: <560988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560988/commits/5fd7763f2671e1aefc9de5dc4b89a7230ebc6031
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command-line interface for E2B sandboxes and sandbox templates (the
@e2b/cli npm package), built from the monorepo release tag with pnpm.
The CLI bundles the `e2b` SDK workspace package, so the pnpm store
covers `@e2b/cli...`; the install uses a hoisted node_modules so the
SDK's runtime undici import resolves like it does under npm.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/e2/e2b/package.nix | 110 ++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/e2/e2b/package.nix

diff --git a/pkgs/by-name/e2/e2b/package.nix b/pkgs/by-name/e2/e2b/package.nix
new file mode 100644
index 000000000000..23dafc66e258
--- /dev/null
+++ b/pkgs/by-name/e2/e2b/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  makeWrapper,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "e2b";
+  version = "2.18.2";
+
+  src = fetchFromGitHub {
+    owner = "e2b-dev";
+    repo = "e2b";
+    tag = "@e2b/cli@${finalAttrs.version}";
+    hash = "sha256-MSPqzhKgINOO+DjN31kI/TdnmBn41Xs5lVdYdX7xl9M=";
+  };
+
+  # The CLI bundles the `e2b` SDK from the same workspace, so both need their dependencies.
+  pnpmWorkspaces = [ "@e2b/cli..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-Qj9P+/t664WI3cMlpTvWzGO1aU9URHG5EikmIoHXbLg=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter=@e2b/cli... run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    pnpm config set --location=project inject-workspace-packages true
+    # A flat node_modules, like npm produces: the bundled SDK resolves undici at runtime.
+    pnpm config set --location=project node-linker hoisted
+    pnpm --filter=@e2b/cli --prod deploy $out/lib
+
+    # pnpm deploy leaves state files with timestamps and build-directory paths
+    # behind, and rewrites the `e2b` workspace dependency to such a path.
+    rm -r $out/lib/node_modules/{.pnpm,.modules.yaml,.pnpm-workspace-state-v1.json} $out/lib/pnpm-lock.yaml
+    cp packages/cli/package.json $out/lib/package.json
+
+    # patchShebangs does not understand `env -S node ...`
+    substituteInPlace $out/lib/dist/index.js \
+      --replace-fail "#!/usr/bin/env -S node --enable-source-maps" "#!${lib.getExe nodejs} --enable-source-maps"
+
+    # commander names the program after the script it was started with, so run
+    # the entrypoint through a link called `e2b`, as the npm bin does.
+    mkdir $out/lib/bin
+    ln -s ../dist/index.js $out/lib/bin/e2b
+
+    # The update notifier can only suggest an npm update.
+    makeWrapper ${lib.getExe nodejs} $out/bin/e2b \
+      --add-flags --enable-source-maps \
+      --add-flags $out/lib/bin/e2b \
+      --set NO_UPDATE_NOTIFIER 1
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=@e2b/cli@(.*)" ];
+  };
+
+  meta = {
+    description = "CLI for managing E2B sandboxes and sandbox templates";
+    homepage = "https://e2b.dev";
+    changelog = "https://github.com/e2b-dev/e2b/blob/@e2b/cli@${finalAttrs.version}/packages/cli/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mishushakov ];
+    mainProgram = "e2b";
+  };
+})
