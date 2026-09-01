From: "Sopy" <contact@sopy.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpm{,-unwrapped}: init at 2026.7
Date: Tue, 01 Sep 2026 21:27:48 +0000
Message-ID: <558921.patch.6c988b73c41b@nixpkgs.nixlore.dev>
In-Reply-To: <558921@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921/commits/6c988b73c41bd1f2662aaf769c11e78f39e1d443
X-GitHub-Login: sopyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: djmaxus <44438314+djmaxus@users.noreply.github.com>
---
 pkgs/by-name/mp/mpm-unwrapped/package.nix | 62 +++++++++++++++++++++++
 pkgs/by-name/mp/mpm-unwrapped/update.sh   | 35 +++++++++++++
 pkgs/by-name/mp/mpm/package.nix           | 24 +++++++++
 3 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpm-unwrapped/package.nix
 create mode 100755 pkgs/by-name/mp/mpm-unwrapped/update.sh
 create mode 100644 pkgs/by-name/mp/mpm/package.nix

diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
new file mode 100644
index 000000000000..9fad7394d376
--- /dev/null
+++ b/pkgs/by-name/mp/mpm-unwrapped/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mpm-unwrapped";
+  version = "2026.7";
+
+  src =
+    let
+      inherit (stdenvNoCC.hostPlatform) system;
+      source =
+        finalAttrs.passthru.supportedPlatforms.${system}
+          or (throw "Platform ${system} is not supported by mpm");
+    in
+    fetchurl {
+      url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${finalAttrs.version}/${source.mathworks_platform}/mpm";
+      inherit (source) hash;
+    };
+
+  dontUnpack = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D ${finalAttrs.src} $out/bin/mpm
+    runHook postInstall
+  '';
+
+  doInstallCheck = stdenvNoCC.hostPlatform.isDarwin;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    supportedPlatforms = {
+      "aarch64-darwin" = {
+        mathworks_platform = "maca64";
+        hash = "sha256-mVEoHkcU3uhMC1dYVZTUw8+/TchdzRd/SNdm3RcmlQc=";
+      };
+      "x86_64-linux" = {
+        mathworks_platform = "glnxa64";
+        hash = "sha256-zdEGLcjTDeIQPr+HE8sZNdcy222QppcY4NSWFjJfP+8=";
+      };
+    };
+
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "MATLAB Package Manager";
+    homepage = "https://www.mathworks.com/products/mpm.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ sopyb ];
+    platforms = lib.attrNames finalAttrs.passthru.supportedPlatforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "mpm";
+  };
+})
diff --git a/pkgs/by-name/mp/mpm-unwrapped/update.sh b/pkgs/by-name/mp/mpm-unwrapped/update.sh
new file mode 100755
index 000000000000..c4d96e56cc83
--- /dev/null
+++ b/pkgs/by-name/mp/mpm-unwrapped/update.sh
@@ -0,0 +1,35 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused gnugrep nix
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+calc_hash() {
+  local platform=$1 version=$2
+  local url="https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/${platform}/mpm"
+  local file_hash
+  file_hash=$(nix-prefetch-url "$url")
+  nix --extra-experimental-features nix-command hash to-sri --type sha256 "$file_hash"
+}
+
+replace_hash() {
+  local platform=$1 hash=$2
+  sed -i "/mathworks_platform = \"$platform\";/{n;s#hash = \"sha256-.*\"#hash = \"$hash\"#}" "$NIX_DRV"
+}
+
+MPM_VER=$(curl -sI https://www.mathworks.com/mpm/glnxa64/mpm \
+  | grep -i '^location:' | grep -oP '/mpm/\K[0-9]{4}\.[0-9]+')
+
+MACA64_HASH=$(calc_hash "maca64" "$MPM_VER")
+GLNXA64_HASH=$(calc_hash "glnxa64" "$MPM_VER")
+
+sed -i "s/version = \".*\"/version = \"$MPM_VER\"/" "$NIX_DRV"
+
+replace_hash "maca64" "$MACA64_HASH"
+replace_hash "glnxa64" "$GLNXA64_HASH"
diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
new file mode 100644
index 000000000000..d7378606d539
--- /dev/null
+++ b/pkgs/by-name/mp/mpm/package.nix
@@ -0,0 +1,24 @@
+{
+  mpm-unwrapped,
+  lib,
+  buildFHSEnv,
+  pam,
+  zlib,
+}:
+
+buildFHSEnv {
+  pname = "mpm";
+  inherit (mpm-unwrapped) version;
+
+  executableName = mpm-unwrapped.meta.mainProgram;
+  runScript = lib.getExe mpm-unwrapped;
+
+  targetPkgs = _: [
+    pam
+    zlib
+  ];
+
+  meta = mpm-unwrapped.meta // {
+    platforms = [ "x86_64-linux" ];
+  };
+}
