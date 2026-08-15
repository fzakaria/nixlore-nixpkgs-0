From: =?utf-8?q?C=C3=A9dric_Prezelin?= <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typescript-svelte-plugin: init at 0.3.52
Date: Sat, 15 Aug 2026 01:07:50 +0000
Message-ID: <552834.patch.6e7b074025ef@nixpkgs.nixlore.dev>
In-Reply-To: <552834@nixpkgs.nixlore.dev>
References: <552834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552834/commits/6e7b074025ef1bca5270d5934ac11d8c81f547d0
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the plugin from the Svelte language-tools monorepo and deploy its runtime peer dependencies for standalone use.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../ty/typescript-svelte-plugin/package.nix   | 92 +++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ty/typescript-svelte-plugin/package.nix

diff --git a/pkgs/by-name/ty/typescript-svelte-plugin/package.nix b/pkgs/by-name/ty/typescript-svelte-plugin/package.nix
new file mode 100644
index 000000000000..1aa8b46f1ecc
--- /dev/null
+++ b/pkgs/by-name/ty/typescript-svelte-plugin/package.nix
@@ -0,0 +1,92 @@
+{
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  lib,
+  nix-update-script,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_10,
+  stdenv,
+}:
+
+let
+  pnpm = pnpm_10;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "typescript-svelte-plugin";
+  version = "0.3.52";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "sveltejs";
+    repo = "language-tools";
+    tag = "typescript-svelte-plugin@${finalAttrs.version}";
+    hash = "sha256-qcY8ikS7spfbMk1zJ1pu+yyBsFYIFCWB/YqANyCZrVc=";
+  };
+
+  pnpmWorkspaces = [ "typescript-svelte-plugin..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 3;
+    hash = "sha256-u78ndXZcWIjJbn6lu010/0IWIWtqvFTYgrTZ++JWiQE=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run --filter=typescript-svelte-plugin... build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pnpm config set --location=project inject-workspace-packages true
+    pnpm --filter=typescript-svelte-plugin \
+      deploy $out/lib/node_modules/typescript-svelte-plugin/
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    node -e "require('$out/lib/node_modules/typescript-svelte-plugin')"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex"
+      "typescript-svelte-plugin@(.*)"
+    ];
+  };
+
+  meta = {
+    description = "TypeScript plugin providing Svelte IntelliSense";
+    homepage = "https://github.com/sveltejs/language-tools/tree/master/packages/typescript-plugin";
+    changelog = "https://github.com/sveltejs/language-tools/blob/typescript-svelte-plugin@${finalAttrs.version}/packages/typescript-plugin/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Tenshock ];
+  };
+})
