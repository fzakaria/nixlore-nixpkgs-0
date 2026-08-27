From: "Linus Emmerich" <emmerichlinus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proton-drive-cli: init at 0.9.0
Date: Thu, 27 Aug 2026 23:25:45 +0000
Message-ID: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
In-Reply-To: <557198@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198/commits/9e84c115a92e521ccc52e1f1d6e25192e2b6ef4d
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/proton-drive-cli/package.nix | 135 +++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-drive-cli/package.nix

diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
new file mode 100644
index 000000000000..11f1da221f22
--- /dev/null
+++ b/pkgs/by-name/pr/proton-drive-cli/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  bun,
+  makeWrapper,
+  versionCheckHook,
+  glib,
+  libsecret,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "proton-drive-cli";
+  version = "0.9.0";
+  src = fetchFromGitHub {
+    owner = "ProtonDriveApps";
+    repo = "sdk";
+    tag = "cli/v${finalAttrs.version}";
+    hash = "sha256-PzLNFh6gbCQ3XbQ6RvUyykGgUV2DM7R65pIxs5grSrY=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/cli";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [ bun ] ++ lib.optional stdenvNoCC.hostPlatform.isLinux makeWrapper;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # `bun build --compile` embeds the JS bundle in the ELF.
+  # Stripping removes it and leaves a binary that just runs plain `bun`.
+  dontStrip = true;
+
+  env = {
+    CLI_APP_VERSION_NAME = "cli-drive-nixos";
+    CLI_VERSION = finalAttrs.version;
+  };
+
+  # cli/tsconfig.json compiles the SDK packages from client/js and
+  # incubating/account/js, which cannot see their dependencies in the isolated
+  # node_modules. Use the copies in node_modules instead, like for crypto.
+  postPatch = ''
+    substituteInPlace tsconfig.json \
+      --replace-fail '"../client/js/src' '"./node_modules/@protontech/drive-sdk/src' \
+      --replace-fail '"../incubating/account/js/src' '"./node_modules/proton-drive-sdk-account/src'
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+    cp -R ${finalAttrs.passthru.nodeModules}/node_modules node_modules
+    runHook postConfigure
+  '';
+
+  # Upstream takes the bundled js SDK version from the latest js/v* git tag,
+  # which is not available here. Read it from the SDK changelog instead.
+  preBuild = ''
+    JS_VERSION=$(sed -n 's|^## js/v\([0-9.]*\) .*|\1|p' ../client/js/CHANGELOG.md | head -n1)
+    [[ -n $JS_VERSION ]] || { echo "Could not determine JS_VERSION" >&2; exit 1; }
+    export JS_VERSION
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    bun run build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 release/proton-drive $out/bin/proton-drive
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    wrapProgram $out/bin/proton-drive --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        glib
+        libsecret
+      ]
+    }
+  '';
+
+  passthru = {
+    nodeModules = stdenvNoCC.mkDerivation {
+      pname = "${finalAttrs.pname}-node-modules";
+      inherit (finalAttrs) version src;
+      sourceRoot = "${finalAttrs.src.name}/cli";
+      strictDeps = true;
+      __structuredAttrs = true;
+      nativeBuildInputs = [
+        bun
+        writableTmpDirAsHomeHook
+      ];
+      dontConfigure = true;
+      dontFixup = true; # keeps the outputHash stable
+      buildPhase = ''
+        runHook preBuild
+        # The isolated linker copies the file: dependencies (client/js,
+        # incubating/account/js) instead of symlinking them by absolute path,
+        # so the output does not depend on the build directory.
+        bun install --force --no-progress --production \
+                    --frozen-lockfile --ignore-scripts \
+                    --os="*" --cpu="*" --linker=isolated
+        runHook postBuild
+      '';
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out
+        cp -R node_modules $out/
+        runHook postInstall
+      '';
+      outputHashMode = "recursive";
+      outputHash = "sha256-0Rxuf8+gG1KzrWrmhH669p/OnG15WjGV//QWLcCE7V8=";
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=cli/v(.*)"
+        "--custom-dep=nodeModules"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Proton Drive command-line interface";
+    homepage = "https://github.com/ProtonDriveApps/sdk/tree/main/cli";
+    changelog = "https://github.com/ProtonDriveApps/sdk/blob/main/cli/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.linusemr618
+      lib.maintainers.utopiatopia
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "proton-drive";
+  };
+})
