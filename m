From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] droid: init at 0.90.0
Date: Wed, 01 Apr 2026 06:21:54 +0000
Message-ID: <505570.patch.e667ae8d026b@nixpkgs.nixlore.dev>
In-Reply-To: <505570@nixpkgs.nixlore.dev>
References: <505570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505570/commits/e667ae8d026bd76674e69d20785a881626de796b
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/droid/package.nix | 82 +++++++++++++++++++++++++++++++
 pkgs/by-name/dr/droid/update.sh   | 41 ++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/dr/droid/package.nix
 create mode 100755 pkgs/by-name/dr/droid/update.sh

diff --git a/pkgs/by-name/dr/droid/package.nix b/pkgs/by-name/dr/droid/package.nix
new file mode 100644
index 000000000000..79668fa742d2
--- /dev/null
+++ b/pkgs/by-name/dr/droid/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenvNoCC,
+  stdenv,
+  fetchurl,
+  patchelf,
+  makeWrapper,
+  ripgrep,
+  xdg-utils,
+}:
+
+let
+  version = "0.90.0";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://downloads.factory.ai/factory-cli/releases/${version}/linux/x64/droid";
+      hash = "sha256-1sVKOoXQh/1Wd5Pog+Mi0DCn/hh+p3Xv1bUaSrKTQKI=";
+    };
+    aarch64-linux = {
+      url = "https://downloads.factory.ai/factory-cli/releases/${version}/linux/arm64/droid";
+      hash = "sha256-LcJaH6680ZlwZ07uBUmef8JlL/BXtVIm4TttuSpmuas=";
+    };
+    x86_64-darwin = {
+      url = "https://downloads.factory.ai/factory-cli/releases/${version}/darwin/x64/droid";
+      hash = "sha256-3+rahoHqxcIxigT7i2QU/ZJqRCyYlMn7rcjbiFt88zs=";
+    };
+    aarch64-darwin = {
+      url = "https://downloads.factory.ai/factory-cli/releases/${version}/darwin/arm64/droid";
+      hash = "sha256-+IOmEw9oy76O0g/EFdhmhxhirVkOgJtEOdl0t3LR06A=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "droid";
+  inherit version;
+
+  src = fetchurl (
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "droid: unsupported system ${stdenvNoCC.hostPlatform.system}")
+  );
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+  dontPatchELF = true;
+
+  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ patchelf ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/libexec/droid
+
+    makeWrapper $out/libexec/droid $out/bin/droid \
+      --prefix PATH : ${
+        lib.makeBinPath ([ ripgrep ] ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ xdg-utils ])
+      }
+
+    runHook postInstall
+  '';
+
+  # The droid binary has JavaScript resources appended after the ELF structure.
+  # Using autoPatchelfHook or patchelf --set-rpath corrupts this appended data.
+  # Only --set-interpreter is safe for this binary.
+  postFixup = lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $out/libexec/droid
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Factory's AI-powered coding agent for autonomous software development";
+    homepage = "https://factory.ai";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames sources;
+    maintainers = with lib.maintainers; [ codgician ];
+    mainProgram = "droid";
+  };
+}
diff --git a/pkgs/by-name/dr/droid/update.sh b/pkgs/by-name/dr/droid/update.sh
new file mode 100755
index 000000000000..090d813c1513
--- /dev/null
+++ b/pkgs/by-name/dr/droid/update.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+path="$nixpkgs/pkgs/by-name/dr/droid/package.nix"
+
+install_script=$(curl -fsSL "https://app.factory.ai/cli")
+new_version=$(echo "$install_script" | grep -oP 'VER="\K[0-9.]+(?=")')
+
+if [ -z "$new_version" ]; then
+  echo "Error: Could not extract version from install script" >&2
+  exit 1
+fi
+
+old_version=$(sed -nE 's/^\s*version = "(.*)".*/\1/p' "$path")
+
+if [[ "$old_version" == "$new_version" ]]; then
+  echo "Current version $old_version is up-to-date"
+  exit 0
+fi
+
+echo "Updating droid: $old_version -> $new_version"
+
+base_url="https://downloads.factory.ai/factory-cli/releases/$new_version"
+
+get_hash() {
+  curl -fsSL "$1" | xargs nix hash convert --hash-algo sha256 --to sri
+}
+
+sed -i "s/version = \"$old_version\"/version = \"$new_version\"/" "$path"
+
+for pair in "x86_64-linux:linux/x64" "aarch64-linux:linux/arm64" "x86_64-darwin:darwin/x64" "aarch64-darwin:darwin/arm64"; do
+  system="${pair%%:*}"
+  url_path="${pair#*:}"
+  hash=$(get_hash "$base_url/$url_path/droid.sha256")
+  sed -i "/$system = {/,/};/s|hash = \"sha256-[^\"]*\"|hash = \"$hash\"|" "$path"
+done
+
+echo "Updated droid: $old_version -> $new_version"
