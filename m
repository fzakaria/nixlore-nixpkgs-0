From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-bin: init at 2.0.1
Date: Mon, 29 Sep 2025 18:34:33 +0000
Message-ID: <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265/commits/6ea57741517bc8905a1b3a34861c39725c2d396a
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code-bin/manifest.json | 34 +++++++
 pkgs/by-name/cl/claude-code-bin/package.nix   | 91 +++++++++++++++++++
 pkgs/by-name/cl/claude-code/package.nix       |  1 +
 pkgs/by-name/cl/claude-code/update.sh         |  5 +-
 4 files changed, 129 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cl/claude-code-bin/manifest.json
 create mode 100644 pkgs/by-name/cl/claude-code-bin/package.nix

diff --git a/pkgs/by-name/cl/claude-code-bin/manifest.json b/pkgs/by-name/cl/claude-code-bin/manifest.json
new file mode 100644
index 000000000000..8469db288914
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-bin/manifest.json
@@ -0,0 +1,34 @@
+{
+  "version": "2.0.1",
+  "buildDate": "2025-09-30T01:53:13Z",
+  "platforms": {
+    "darwin-arm64": {
+      "checksum": "7bb86f84cf3ef3fdc6d2cd37d6c150198fa37a974e94ea32ec21506063985d25",
+      "size": 74021136
+    },
+    "darwin-x64": {
+      "checksum": "ea59456624a678155d5e42d5c38dc15c3971c3d11622720560c550606079225c",
+      "size": 79662304
+    },
+    "linux-arm64": {
+      "checksum": "1dd10a4dce9e66907476be30cfe5f80f778c04d91086e1da06855897ddd626df",
+      "size": 108962618
+    },
+    "linux-x64": {
+      "checksum": "f22d62d0d0893fe9be472a2c808136971accfb433f3ee74d3c89800814c196cc",
+      "size": 115564748
+    },
+    "linux-arm64-musl": {
+      "checksum": "3fe2a8231f1137f2b26f7c9f0564f2f22ab4c1634b2118e4c706c77c96aa58d7",
+      "size": 103804914
+    },
+    "linux-x64-musl": {
+      "checksum": "1247d493150205b8c1c3bb4605e584afd60e05ab7ae933068f80c9a76ae4a1de",
+      "size": 107938436
+    },
+    "win32-x64": {
+      "checksum": "eb045cb52d30d5c16ace261649c902d183ee3e8e20eb7e71b5c44494afd3b1df",
+      "size": 0
+    }
+  }
+}
diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
new file mode 100644
index 000000000000..0bfac1d3fdbe
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-bin/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  makeBinaryWrapper,
+  installShellFiles,
+  writeScript,
+  updateChannel ? "stable",
+  manifestFile ? ./manifest.json,
+}:
+let
+  gcsBucket = "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819/claude-code-releases";
+  manifest = lib.importJSON manifestFile;
+  platforms = {
+    x86_64-linux = "linux-x64";
+    aarch64-linux = "linux-arm64";
+    x86_64-darwin = "darwin-x64";
+    aarch64-darwin = "darwin-arm64";
+  };
+  platform = platforms.${stdenvNoCC.hostPlatform.system};
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "claude-code-bin";
+  version = manifest.version or "unstable";
+
+  src = fetchurl {
+    url = "${gcsBucket}/${finalAttrs.version}/${platform}/claude";
+    sha256 = manifest.platforms.${platform}.checksum;
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  # otherwise the bun runtime is executed instead of the binary
+  dontStrip = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals (!stdenvNoCC.isDarwin) [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin $src
+    wrapProgram $out/bin/claude \
+      --set DISABLE_AUTOUPDATER 1
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+  # does not work with sandbox enabled on darwin
+  # TypeError: failed to initialize Segmenter at /$bunfs/root/claude
+  doInstallCheck = !stdenvNoCC.isDarwin;
+
+  passthru.updateScript = writeScript "update-claude-code-bin" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell --pure -i bash -p curl cacert
+
+    set -euo pipefail
+
+    # https://claude.ai/install.sh
+    version="$(curl -fsSL "${gcsBucket}/${updateChannel}")"
+    curl -fsSL "${gcsBucket}/$version/manifest.json" -o "${toString manifestFile}"
+  '';
+
+  meta = {
+    description = "Agentic coding tool that lives in your terminal, understands your codebase, and helps you code faster";
+    homepage = "https://github.com/anthropics/claude-code";
+    downloadPage = "https://www.npmjs.com/package/@anthropic-ai/claude-code";
+    changelog = "https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      mirkolenz
+      xiaoxiangmoe
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "claude";
+    platforms = lib.attrNames platforms;
+  };
+})
diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index cbd8df60ec7c..c0c494b371fa 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -47,6 +47,7 @@ buildNpmPackage (finalAttrs: {
     description = "Agentic coding tool that lives in your terminal, understands your codebase, and helps you code faster";
     homepage = "https://github.com/anthropics/claude-code";
     downloadPage = "https://www.npmjs.com/package/@anthropic-ai/claude-code";
+    changelog = "https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       malo
diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
index b9aed11abae8..5f0c03010466 100755
--- a/pkgs/by-name/cl/claude-code/update.sh
+++ b/pkgs/by-name/cl/claude-code/update.sh
@@ -6,5 +6,6 @@ set -euo pipefail
 version=$(npm view @anthropic-ai/claude-code version)
 
 # Update version and hashes
-AUTHORIZED=1 NIXPKGS_ALLOW_UNFREE=1 nix-update claude-code --version="$version" --generate-lockfile
-nix-update vscode-extensions.anthropic.claude-code --use-update-script --version "$version"
+AUTHORIZED=1 NIXPKGS_ALLOW_UNFREE=1 nix-update claude-code --version "$version" --generate-lockfile
+nix-update vscode-extensions.anthropic.claude-code --use-update-script
+nix-update claude-code-bin --use-update-script
