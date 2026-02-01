From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmster: init at 0.0.5-2
Date: Sun, 01 Feb 2026 17:28:35 +0000
Message-ID: <485978.patch.a9a048bc4aa7@nixpkgs.nixlore.dev>
In-Reply-To: <485978@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978/commits/a9a048bc4aa741c8cbe519c7c33d06821af53e83
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmster/manifest.json |   8 ++
 pkgs/by-name/ll/llmster/package.nix   | 122 ++++++++++++++++++++++++++
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/ll/llmster/manifest.json
 create mode 100644 pkgs/by-name/ll/llmster/package.nix

diff --git a/pkgs/by-name/ll/llmster/manifest.json b/pkgs/by-name/ll/llmster/manifest.json
new file mode 100644
index 000000000000..a6b5771a309f
--- /dev/null
+++ b/pkgs/by-name/ll/llmster/manifest.json
@@ -0,0 +1,8 @@
+{
+  "version": "0.0.5-2",
+  "checksums": {
+    "darwin-arm64": "fb9bd9fb3493617233fc49c3096c6c991eb23801432712e1e34c5a249022687b6fdd4de6dec3b6943ccee06067c3be715248d5002d3116f4514d2f4e9c3437ef",
+    "linux-arm64": "62f5009148813dd59fc62cee5d2c270364b4e13ea40c4765735a4c81e01bf75a6eae2a3d9bbdd1a9d4b1eb91989fc4063abf2740ce2cfb24b21793e50f832764",
+    "linux-x64": "06cce0fcb7f5bc355484977079b19bc42ec9156c09042756ed63bb9209e828832d987532a3f15ed99113e602101f35ca3d8736f060b4d8b69fcaa9f8c9711544"
+  }
+}
diff --git a/pkgs/by-name/ll/llmster/package.nix b/pkgs/by-name/ll/llmster/package.nix
new file mode 100644
index 000000000000..62dbc8f75c1c
--- /dev/null
+++ b/pkgs/by-name/ll/llmster/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  addDriverRunpath,
+  patchelf,
+  makeBinaryWrapper,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  writeScript,
+  libxcrypt-legacy,
+  appVariant ? "full",
+  manifestFile ? ./manifest.json,
+}:
+let
+  manifest = lib.importJSON manifestFile;
+  versionParts = lib.splitString "-" manifest.version;
+  version = lib.head versionParts;
+  build = lib.last versionParts;
+  platforms = {
+    aarch64-darwin = "darwin-arm64";
+    aarch64-linux = "linux-arm64";
+    x86_64-linux = "linux-x64";
+  };
+  platform = platforms.${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "llmster";
+  version = "${version}+${build}";
+
+  src = fetchurl {
+    url = "https://llmster.lmstudio.ai/download/${version}-${build}-${platform}.${appVariant}.tar.gz";
+    sha512 = manifest.checksums.${platform};
+  };
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc
+    libxcrypt-legacy
+  ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    addDriverRunpath
+    patchelf
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec
+    mv llmster .bundle $out/libexec/
+    makeWrapper $out/libexec/llmster $out/bin/llmster
+
+    runHook postInstall
+  '';
+
+  # Bun-compiled executables (llmster, node, lms) embed runtime data after the ELF sections.
+  # patchelf --add-rpath and autoPatchelfHook's --set-rpath rearrange ELF sections to grow
+  # .dynamic/.dynstr, which shifts the appended data and causes SIGSEGV at runtime.
+  #
+  # For executables: only patch the interpreter (minimal, less likely to corrupt) and provide
+  # library paths via LD_LIBRARY_PATH through a binary wrapper instead of modifying the rpath.
+  # For shared libraries (.so/.node): these are standard ELF without appended data, so patching
+  # the rpath with --add-rpath is safe.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    local interpreter="$(cat $NIX_CC/nix-support/dynamic-linker)"
+    local rpath="${lib.makeLibraryPath (finalAttrs.buildInputs ++ [ addDriverRunpath.driverLink ])}"
+    find $out/libexec -type f \( -executable -o -name '*.so' -o -name '*.so.*' -o -name '*.node' \) | while read -r file; do
+      if patchelf --print-interpreter "$file" &>/dev/null; then
+        patchelf --set-interpreter "$interpreter" "$file"
+        wrapProgram "$file" \
+          --prefix LD_LIBRARY_PATH : "$rpath"
+      elif patchelf --print-rpath "$file" &>/dev/null; then
+        patchelf --add-rpath "$rpath" "$file"
+      fi
+    done
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
+  strictDeps = true;
+
+  passthru.updateScript = writeScript "update-llmster" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell --pure -i bash -p curl jq cacert gawk
+
+    set -euo pipefail
+
+    version="$(curl -fsSL "https://lmstudio.ai/install.sh" | awk -F'"' '/^APP_VERSION=/ {print $2; exit}')"
+    manifest="$(jq -n --arg v "$version" '{version: $v, checksums: {}}')"
+
+    for platform in ${toString (lib.attrValues platforms)}; do
+      checksum="$(curl -fsSL "https://llmster.lmstudio.ai/download/$version-$platform.${appVariant}.sha512" 2>/dev/null)" || continue
+      manifest="$(echo "$manifest" | jq --arg p "$platform" --arg c "$checksum" '.checksums[$p] = $c')"
+    done
+
+    echo "$manifest" > "${toString manifestFile}"
+  '';
+
+  meta = {
+    description = "CLI tool for LM Studio - discover, download, and run local LLMs";
+    homepage = "https://lmstudio.ai";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ mirkolenz ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "llmster";
+    platforms = lib.attrNames platforms;
+  };
+})
