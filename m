From: "Vitor Pavan" <vipavani@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctx7: init at 0.3.9
Date: Mon, 30 Mar 2026 09:42:37 +0000
Message-ID: <504942.patch.b310e52556e0@nixpkgs.nixlore.dev>
In-Reply-To: <504942@nixpkgs.nixlore.dev>
References: <504942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504942/commits/b310e52556e0f5a3f9a04c1f1f8cb02fdd7a0a40
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctx7/package.nix    | 73 +++++++++++++++++++++++++++++
 pkgs/by-name/ct/ctx7/tsup.config.ts | 20 ++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctx7/package.nix
 create mode 100644 pkgs/by-name/ct/ctx7/tsup.config.ts

diff --git a/pkgs/by-name/ct/ctx7/package.nix b/pkgs/by-name/ct/ctx7/package.nix
new file mode 100644
index 000000000000..6465d1f754a0
--- /dev/null
+++ b/pkgs/by-name/ct/ctx7/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_10,
+  nodejs,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ctx7";
+  version = "0.3.9";
+
+  src = fetchFromGitHub {
+    owner = "upstash";
+    repo = "context7";
+    rev = "ab17551de1a3fcd088f317c01bdb000f5f3c6e21";
+    hash = "sha256-nrJCYezH9VDd1Ptpg5xATx0ByweTw8dkKT2y3rnFHd8=";
+  };
+
+  postUnpack = ''
+    chmod -R +w .
+  '';
+
+  postPatch = ''
+    cp ${./tsup.config.ts} tsup.config.ts
+  '';
+
+  sourceRoot = "${finalAttrs.src.name}/packages/cli";
+
+  pnpmRoot = "../..";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-8RRHfCTZVC91T1Qx+ACCo2oG4ZwMNy5WYakCjmBhe3Q=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp dist/index.js $out/bin/ctx7
+    chmod +x $out/bin/ctx7
+    cp package.json $out/package.json
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for managing AI coding skills and documentation context";
+    homepage = "https://context7.com";
+    changelog = "https://github.com/upstash/context7/releases/tag/ctx7@${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "ctx7";
+    maintainers = with lib.maintainers; [ vitorpavani ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ct/ctx7/tsup.config.ts b/pkgs/by-name/ct/ctx7/tsup.config.ts
new file mode 100644
index 000000000000..00d6639a9d81
--- /dev/null
+++ b/pkgs/by-name/ct/ctx7/tsup.config.ts
@@ -0,0 +1,20 @@
+import { defineConfig } from "tsup";
+
+export default defineConfig({
+  entry: ["src/index.ts"],
+  format: ["esm"],
+  dts: true,
+  clean: true,
+  sourcemap: true,
+  banner: {
+    js: "#!/usr/bin/env node\nimport { createRequire } from 'module'; const require = createRequire(import.meta.url);",
+  },
+  noExternal: [/./],
+  external: [
+    "@inquirer/core",
+    "@inquirer/type",
+    "@inquirer/prompts",
+    "mute-stream",
+    "stream",
+  ],
+});
