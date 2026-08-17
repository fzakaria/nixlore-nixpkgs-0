From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gloomberb: init at 0.10.4
Date: Mon, 17 Aug 2026 19:52:30 +0000
Message-ID: <553698.patch.1e6b6fbefac8@nixpkgs.nixlore.dev>
In-Reply-To: <553698@nixpkgs.nixlore.dev>
References: <553698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553698/commits/1e6b6fbefac8d7372dcac07eb620e8d115f1e9b9
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (deepseek-v4-flash)
---
 .../gl/gloomberb/disable-autoupdate.patch     |  15 ++
 pkgs/by-name/gl/gloomberb/package.nix         | 180 ++++++++++++++++++
 2 files changed, 195 insertions(+)
 create mode 100644 pkgs/by-name/gl/gloomberb/disable-autoupdate.patch
 create mode 100644 pkgs/by-name/gl/gloomberb/package.nix

diff --git a/pkgs/by-name/gl/gloomberb/disable-autoupdate.patch b/pkgs/by-name/gl/gloomberb/disable-autoupdate.patch
new file mode 100644
index 000000000000..834f1d3c5aeb
--- /dev/null
+++ b/pkgs/by-name/gl/gloomberb/disable-autoupdate.patch
@@ -0,0 +1,15 @@
+diff --git a/src/updater.ts b/src/updater.ts
+index 7ee2b1d8..5f1d7e3d 100644
+--- a/src/updater.ts
++++ b/src/updater.ts
+@@ -164,6 +164,10 @@ export function detectUpdateAction(
+   execPath = getRuntimeProcess()?.execPath ?? "",
+   argv = getRuntimeProcess()?.argv ?? [],
+ ): UpdateAction | null {
++  // Self-update rewrites the binary in place, which is impossible when running
++  // from the read-only Nix store. Disable it for nixpkgs builds.
++  if (execPath.includes("/nix/store/")) return null;
++
+   if (isMacAppBundleExecutable(execPath)) return null;
+   if (isBundledDesktopTuiRuntime(execPath, argv)) return null;
+ 
diff --git a/pkgs/by-name/gl/gloomberb/package.nix b/pkgs/by-name/gl/gloomberb/package.nix
new file mode 100644
index 000000000000..8a95f26dddcc
--- /dev/null
+++ b/pkgs/by-name/gl/gloomberb/package.nix
@@ -0,0 +1,180 @@
+{
+  lib,
+  stdenv,
+  bun,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+let
+  # bun build --compile embeds the OpenTUI native package matching the
+  # platform the binary runs on (stdenv.hostPlatform); this mirrors how
+  # upstream scripts/build.ts picks it.
+  nativePackageFor =
+    {
+      x86_64-linux = {
+        target = "bun-linux-x64";
+        nativePackage = "@opentui/core-linux-x64";
+      };
+      aarch64-linux = {
+        target = "bun-linux-arm64";
+        nativePackage = "@opentui/core-linux-arm64";
+      };
+      x86_64-darwin = {
+        target = "bun-darwin-x64";
+        nativePackage = "@opentui/core-darwin-x64";
+      };
+      aarch64-darwin = {
+        target = "bun-darwin-arm64";
+        nativePackage = "@opentui/core-darwin-arm64";
+      };
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "gloomberb: Platform ${stdenv.hostPlatform.system} is not packaged yet.");
+
+  node_modules =
+    finalAttrs:
+    stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-node_modules";
+      inherit (finalAttrs) version src;
+
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
+
+      dontConfigure = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+        bun install \
+          --cpu="*" \
+          --frozen-lockfile \
+          --ignore-scripts \
+          --no-progress \
+          --os="*"
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -R ./node_modules $out/
+
+        runHook postInstall
+      '';
+
+      # The node_modules output is a fixed-output derivation so it can be
+      # fetched offline; the hash covers every platform's native packages
+      # fetched via --cpu="*" --os="*".
+      dontFixup = true;
+
+      outputHash = "sha256-ID6AwV15r+BvGTfRu7aPZN2cozFqyPO2NhqelcfVDPY=";
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gloomberb";
+  version = "0.10.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "gloom-sh";
+    repo = "gloomberb";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wGGPV32lk4MteY1gvsR55pL7qtM0TLAapr46zuGr4m4=";
+  };
+
+  patches = [
+    # Self-update rewrites the binary in place; impossible in the read-only
+    # Nix store. Return no update action when running from /nix/store/.
+    ./disable-autoupdate.patch
+  ];
+
+  nativeBuildInputs = [
+    bun
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${node_modules finalAttrs}/node_modules .
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+        runHook preBuild
+
+        mkdir -p dist
+        cat > dist/.gloomberb-compile-entry.ts <<'EOF'
+    import "${nativePackageFor.nativePackage}";
+    import "../src/cli/entry.ts";
+    EOF
+        bun build \
+          --compile \
+          --target=${nativePackageFor.target} \
+          dist/.gloomberb-compile-entry.ts \
+          --outfile=dist/gloomberb
+
+        runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ./dist/gloomberb $out/bin/gloomberb
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    codesign --force --sign - $out/bin/gloomberb
+  '';
+
+  # strip removes the embedded JS bundle from the binary
+  dontStrip = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+
+  doInstallCheck = true;
+
+  passthru = {
+    node_modules = node_modules finalAttrs;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "node_modules"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Open-source finance terminal";
+    homepage = "https://github.com/gloom-sh/gloomberb";
+    changelog = "https://github.com/gloom-sh/gloomberb/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ repparw ];
+    mainProgram = "gloomberb";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+  };
+})
