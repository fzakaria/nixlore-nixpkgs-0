From: "Arto Gahr" <artogahr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcpc: init at 0.8.0
Date: Sun, 01 Nov 2026 13:40:22 +0000
Message-ID: <581763.patch.4f7c8be107ec@nixpkgs.nixlore.dev>
In-Reply-To: <581763@nixpkgs.nixlore.dev>
References: <581763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581763/commits/4f7c8be107ec17204b6687021a349ae3b20d0363
X-GitHub-Login: artogahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mc/mcpc/package.nix | 83 ++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcpc/package.nix

diff --git a/pkgs/by-name/mc/mcpc/package.nix b/pkgs/by-name/mc/mcpc/package.nix
new file mode 100644
index 000000000000..410c862935b8
--- /dev/null
+++ b/pkgs/by-name/mc/mcpc/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mcpc";
+  version = "0.8.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "apify";
+    repo = "mcpc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jFuvJuSRrWaw9I6axZVqQ5S0LRpVbu3avsEFV3XR2+Q=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 5;
+    hash = "sha256-EwlILfwggh6JDafbEb5frVzn3qnWVElaUGOmTpA7SqA=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_10
+    pnpmConfigHook
+    makeWrapper
+  ];
+
+  buildInputs = [ nodejs ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm run build
+    runHook postBuild
+  '';
+
+  # `pnpm prune --prod` tries to reach the network, so reinstall only the runtime dependencies.
+  installPhase = ''
+    runHook preInstall
+    rm -rf node_modules
+    pnpm install --offline --prod --ignore-scripts --frozen-lockfile
+    # These pnpm state files contain timestamps and break reproducibility.
+    rm node_modules/.modules.yaml node_modules/.pnpm-workspace-state-v1.json
+    mkdir -p $out/lib/mcpc $out/bin
+    cp -r bin dist skills node_modules package.json $out/lib/mcpc/
+    makeWrapper ${lib.getExe nodejs} $out/bin/mcpc --add-flags $out/lib/mcpc/bin/mcpc
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  # When the keyring module fails to load, mcpc silently stores credentials in a plain file.
+  postInstallCheck = ''
+    (cd $out/lib/mcpc && ${lib.getExe nodejs} -e "require('@napi-rs/keyring')")
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line client for the Model Context Protocol (MCP)";
+    homepage = "https://github.com/apify/mcpc";
+    changelog = "https://github.com/apify/mcpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "mcpc";
+    inherit (nodejs.meta) platforms;
+    maintainers = with lib.maintainers; [ artogahr ];
+  };
+})
