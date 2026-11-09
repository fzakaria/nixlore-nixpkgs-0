From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] excalidraw-cli: init at 0.2.0
Date: Mon, 09 Nov 2026 16:05:28 +0000
Message-ID: <585551.patch.879fc9e397a0@nixpkgs.nixlore.dev>
In-Reply-To: <585551@nixpkgs.nixlore.dev>
References: <585551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585551/commits/879fc9e397a0e095d24df956f1aa42ccfd76f54a
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush (copilot/grok-4.7)
---
 pkgs/by-name/ex/excalidraw-cli/package.nix | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ex/excalidraw-cli/package.nix

diff --git a/pkgs/by-name/ex/excalidraw-cli/package.nix b/pkgs/by-name/ex/excalidraw-cli/package.nix
new file mode 100644
index 000000000000..6b2e56b5d32f
--- /dev/null
+++ b/pkgs/by-name/ex/excalidraw-cli/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_11,
+  pnpmBuildHook,
+  pnpmConfigHook,
+  npmHooks,
+  util-linux,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "excalidraw-cli";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "excalidraw";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZZu6xFh0C2GmrnKsBi08vlg9yCjNpetB81pveOKP2pE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-74UpK2waLl5bAt3SS8vcT/35sDZtRUhR0U9xtF9t9Wc=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpmBuildHook
+    pnpm_11
+    npmHooks.npmInstallHook
+  ];
+
+  doCheck = true;
+  __darwinAllowLocalNetworking = true;
+  nativeCheckInputs = [ util-linux ];
+  checkPhase = ''
+    runHook preCheck
+
+    pnpm test
+
+    runHook postCheck
+  '';
+
+  preInstall = ''
+    CI=true pnpm prune --prod --ignore-scripts
+  '';
+
+  dontNpmPrune = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage Excalidraw workspace resources through the public API and render scenes locally as PNG";
+    homepage = "https://github.com/excalidraw/cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ davinci42 ];
+    mainProgram = "excalidraw";
+    platforms = nodejs.meta.platforms;
+  };
+})
