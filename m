From: "EloToJaa" <elotoja@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] better-context: init at 1.0.51
Date: Fri, 23 Jan 2026 09:51:22 +0000
Message-ID: <482995.patch.d0cc66bd3f01@nixpkgs.nixlore.dev>
In-Reply-To: <482995@nixpkgs.nixlore.dev>
References: <482995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482995/commits/d0cc66bd3f01bd0659a6e2127ef0977c374ce591
X-GitHub-Login: EloToJaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/better-context/build-binaries.ts       |  72 ++++++++
 pkgs/by-name/be/better-context/package.nix    | 157 ++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100644 pkgs/by-name/be/better-context/build-binaries.ts
 create mode 100644 pkgs/by-name/be/better-context/package.nix

diff --git a/pkgs/by-name/be/better-context/build-binaries.ts b/pkgs/by-name/be/better-context/build-binaries.ts
new file mode 100644
index 000000000000..58fe63278c2f
--- /dev/null
+++ b/pkgs/by-name/be/better-context/build-binaries.ts
@@ -0,0 +1,72 @@
+import { $ } from "bun";
+import solidPlugin from "@opentui/solid/bun-plugin";
+
+const targetArg = process.argv[2];
+const versionArg = process.argv[3];
+
+if (!targetArg || !versionArg) {
+  console.error("Usage: build-binaries.ts <target> <version>");
+  process.exit(1);
+}
+
+const allTargets = [
+  "bun-linux-x64",
+  "bun-linux-arm64",
+  "bun-darwin-x64",
+  "bun-darwin-arm64",
+] as const;
+
+type Target = (typeof allTargets)[number];
+
+const outputNames: Record<Target, string> = {
+  "bun-linux-x64": "btca-linux-x64",
+  "bun-linux-arm64": "btca-linux-arm64",
+  "bun-darwin-x64": "btca-darwin-x64",
+  "bun-darwin-arm64": "btca-darwin-arm64",
+};
+
+function isValidTarget(target: string): target is Target {
+  return allTargets.includes(target as Target);
+}
+
+async function main() {
+  if (!isValidTarget(targetArg)) {
+    console.error(`Invalid target: ${targetArg}`);
+    console.error(`Valid targets: ${allTargets.join(", ")}`);
+    process.exit(1);
+  }
+
+  const target = targetArg;
+  const version = versionArg;
+
+  await $`mkdir -p dist`;
+
+  const outfile = `dist/${outputNames[target]}`;
+  console.log(`Building ${target} -> ${outfile} (v${version})`);
+
+  const result = await Bun.build({
+    entrypoints: ["src/index.ts"],
+    target: "bun",
+    plugins: [solidPlugin],
+    define: {
+      __VERSION__: `"${version}"`,
+    },
+    compile: {
+      target,
+      outfile,
+      autoloadBunfig: false,
+    },
+  });
+
+  if (!result.success) {
+    console.error(`Build failed for ${target}:`, result.logs);
+    process.exit(1);
+  }
+
+  console.log("Done building");
+}
+
+main().catch((err) => {
+  console.error(err);
+  process.exit(1);
+});
diff --git a/pkgs/by-name/be/better-context/package.nix b/pkgs/by-name/be/better-context/package.nix
new file mode 100644
index 000000000000..3e75bcd5b930
--- /dev/null
+++ b/pkgs/by-name/be/better-context/package.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  bun,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}: let
+  pname = "better-context";
+  version = "1.0.51";
+
+  src = fetchFromGitHub {
+    owner = "davis7dotsh";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-N8fZBnA7HGz89Oj3cnjEMCd3koo/Dm07yoeUTlRGlyI=";
+  };
+
+  # Platform-specific mapping
+  platformMap = {
+    "x86_64-linux" = {
+      bunTarget = "bun-linux-x64";
+      binary = "btca-linux-x64";
+    };
+    "aarch64-linux" = {
+      bunTarget = "bun-linux-arm64";
+      binary = "btca-linux-arm64";
+    };
+    "x86_64-darwin" = {
+      bunTarget = "bun-darwin-x64";
+      binary = "btca-darwin-x64";
+    };
+    "aarch64-darwin" = {
+      bunTarget = "bun-darwin-arm64";
+      binary = "btca-darwin-arm64";
+    };
+  };
+
+  platformInfo =
+    platformMap.${stdenv.hostPlatform.system}
+    or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
+
+  node_modules = stdenvNoCC.mkDerivation {
+    pname = "${pname}-node_modules";
+    inherit version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      find . -type d -name node_modules -exec cp -R --parents {} $out \;
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-BfTb6RoZvWX5g6+rHagVDyX7PzBheQK47UL0Wmb7HrM=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+  stdenv.mkDerivation (finalAttrs: {
+    inherit pname version src node_modules;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    configurePhase = ''
+      runHook preConfigure
+
+      cp -R ${node_modules}/. .
+
+      chmod -R u+w node_modules/.bin 2>/dev/null || true
+      rm -f node_modules/.bin/turbo
+
+      cp ${./build-binaries.ts} apps/cli/scripts/build-binaries.ts
+
+      runHook postConfigure
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+
+      bun run --cwd apps/cli scripts/build-binaries.ts ${platformInfo.bunTarget} ${version}
+
+      runHook postBuild
+    '';
+
+    # Don't strip the binary - it breaks bun compiled executables
+    dontStrip = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      # Install the platform-specific binary
+      install -Dm755 apps/cli/dist/${platformInfo.binary} $out/bin/btca
+
+      runHook postInstall
+    '';
+
+    nativeInstallCheckInputs = [
+      versionCheckHook
+      writableTmpDirAsHomeHook
+    ];
+    doInstallCheck = true;
+    versionCheckProgramArg = "--version";
+    versionCheckKeepEnvironment = ["HOME"];
+
+    passthru = {
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "node_modules"
+        ];
+      };
+    };
+
+    meta = {
+      description = "A better way to get up to date context on libraries/technologies in your projects";
+      homepage = "https://github.com/davis7dotsh/better-context";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [EloToJaa];
+      sourceProvenance = with lib.sourceTypes; [fromSource];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "x86_64-darwin"
+        "aarch64-darwin"
+      ];
+      mainProgram = "btca";
+    };
+  })
