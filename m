From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knip: init at 6.43.0
Date: Wed, 28 Oct 2026 20:17:15 +0000
Message-ID: <580218.patch.bc7c61263cee@nixpkgs.nixlore.dev>
In-Reply-To: <580218@nixpkgs.nixlore.dev>
References: <580218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580218/commits/bc7c61263cee72a3b4b29117cf1557e75c2f89b6
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find and fix unused dependencies, exports and files in JavaScript and
TypeScript projects.

https://knip.dev
https://github.com/webpro-nl/knip/releases/tag/knip@6.43.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/kn/knip/package.nix | 100 +++++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/kn/knip/package.nix

diff --git a/pkgs/by-name/kn/knip/package.nix b/pkgs/by-name/kn/knip/package.nix
new file mode 100644
index 000000000000..79eab1fcbef2
--- /dev/null
+++ b/pkgs/by-name/kn/knip/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_11,
+  typescript_7,
+  nodejs-slim,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+let
+  pnpm = pnpm_11;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "knip";
+  version = "6.43.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "webpro-nl";
+    repo = "knip";
+    tag = "knip@${finalAttrs.version}";
+    hash = "sha256-oybKKsbXqdLeN52xiP+Fd+7MgLZi8ruaSUZex7yabJk=";
+  };
+
+  pnpmWorkspaces = [ "knip" ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-J/mVcEI4F/toYWavderN5iwi2VBMh0o0vfS4Cb7V2pc=";
+  };
+
+  nativeBuildInputs = [
+    nodejs-slim
+    pnpmConfigHook
+    pnpm
+    makeBinaryWrapper
+    typescript_7
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Equivalent to upstream's `pnpm run build`, but using typescript_7 from
+    # nixpkgs instead of the prebuilt tsc binary from npm.
+    pushd packages/knip
+    pnpm run generate-plugin-defs
+    tsc
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pnpm --filter knip deploy --prod --offline --ignore-scripts $out/lib/knip
+    rm $out/lib/knip/{pnpm-lock.yaml,pnpm-workspace.yaml}
+
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/knip \
+      --add-flags $out/lib/knip/bin/knip.js
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=knip@(.*)" ];
+  };
+
+  meta = {
+    description = "Find and fix unused dependencies, exports and files in JavaScript and TypeScript projects";
+    homepage = "https://knip.dev";
+    changelog = "https://github.com/webpro-nl/knip/releases/tag/knip@${finalAttrs.version}";
+    license = lib.licenses.isc;
+    mainProgram = "knip";
+    maintainers = with lib.maintainers; [ vitorpavani ];
+    platforms = nodejs-slim.meta.platforms;
+    # oxc-parser and oxc-resolver ship prebuilt native bindings and WASM from npm.
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+      binaryBytecode
+    ];
+  };
+})
