From: "Marcin Rogacki" <rogacki.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yaml-schema-lint: init at 2.1.0
Date: Fri, 30 Oct 2026 14:34:45 +0000
Message-ID: <580998.patch.fa21761a2a18@nixpkgs.nixlore.dev>
In-Reply-To: <580998@nixpkgs.nixlore.dev>
References: <580998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580998/commits/fa21761a2a18eb9a26905ac23ea10c3870e98aa3
X-GitHub-Login: marcinrogacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A CLI wrapper around well known yaml-language-server. Language server does not
provide CLI making impossible to use same engine during development and CI
pipelines. Tool is having around 100-200 weekly downloads from npm.
---
 pkgs/by-name/ya/yaml-schema-lint/package.nix | 95 ++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaml-schema-lint/package.nix

diff --git a/pkgs/by-name/ya/yaml-schema-lint/package.nix b/pkgs/by-name/ya/yaml-schema-lint/package.nix
new file mode 100644
index 000000000000..f1c55d793529
--- /dev/null
+++ b/pkgs/by-name/ya/yaml-schema-lint/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenvNoCC,
+  nodejs_24,
+  pnpm_10,
+  pnpmConfigHook,
+  nix-update-script,
+  runCommand,
+  testers,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  npmHooks,
+  versionCheckHook,
+  nixosTests,
+}:
+let
+  pnpm = pnpm_10;
+  nodejs = nodejs_24;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "yaml-schema-lint";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "X-Guardian";
+    repo = "yaml-schema-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ANcJOnVlznjknHPB6FUyNbm4OSyHXcmxvvJiHa+vTtw=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-RgbIhSZpnStopVYwbvKBMyieLy/yBkg5zeVIaNWAOLU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pnpm
+    pnpmConfigHook
+    nodejs
+    npmHooks.npmInstallHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+    pnpm prune --prod
+
+    runHook postBuild
+  '';
+
+  dontNpmPrune = true;
+
+  # A pnpm metadata embeds the build time and a random /build/tmp store path.
+  # Verified by `nix-build -A yaml-schema-lint --check --keep-failed` and
+  # `nix run nixpkgs#diffoscopeMinimal`
+  preInstall = ''
+    echo "Removing non-deterministic files"
+    files="node_modules/.modules.yaml node_modules/.pnpm-workspace-state-v1.json"
+    for file in $files; do
+      rm "$file" && echo "Removed: $file"
+    done
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      nixos-test = nixosTests.yaml-schema-lint;
+    };
+  };
+
+  meta = {
+    description = "Lint YAML files against JSON schemas using the yaml-language-server";
+    longDescription = ''
+      A CLI wrapper that validates syntax and schema compliance, with schemas loaded from a settings file and
+      schemastore.org.
+    '';
+    homepage = "https://github.com/X-Guardian/yaml-schema-lint";
+    changelog = "https://github.com/X-Guardian/yaml-schema-lint/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ marcinrogacki ];
+    mainProgram = "yaml-schema-lint";
+    platforms = lib.platforms.unix;
+  };
+})
