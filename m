From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jcode: init at 0.99.1
Date: Sat, 07 Nov 2026 07:30:00 +0000
Message-ID: <584320.patch.971ccf5984b3@nixpkgs.nixlore.dev>
In-Reply-To: <584320@nixpkgs.nixlore.dev>
References: <584320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584320/commits/971ccf5984b3ac9898e92baf56704b9731fa1229
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jcode is a coding agent harness written in Rust, built for heavy
multi-agent development workflows. It ships prebuilt release binaries for
Linux and macOS on x86_64 and aarch64.

The release archives are used instead of building from source because the
project is a large Rust workspace with a heavy dependency tree. The
upstream archives do not have a uniform layout, so the binary is located
by inspecting its ELF/Mach-O magic bytes rather than by file name.

Anonymous usage telemetry is disabled by default in the wrapper, so that
using the package does not opt users into collecting statistics.
---
 pkgs/by-name/jc/jcode/package.nix | 132 ++++++++++++++++++++++++++++++
 pkgs/by-name/jc/jcode/update.sh   |  82 +++++++++++++++++++
 2 files changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/jc/jcode/package.nix
 create mode 100755 pkgs/by-name/jc/jcode/update.sh

diff --git a/pkgs/by-name/jc/jcode/package.nix b/pkgs/by-name/jc/jcode/package.nix
new file mode 100644
index 000000000000..aaedffc55d11
--- /dev/null
+++ b/pkgs/by-name/jc/jcode/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  libgcc,
+  makeWrapper,
+  openssl,
+  versionCheckHook,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  pname = "jcode";
+  version = "0.99.1";
+
+  # jcode ships prebuilt release archives, one per platform. The archive
+  # layout differs: only the x86_64-linux archive bundles a launcher shell
+  # script next to the real ELF binary, every other archive contains the
+  # binary alone.
+  archiveName = {
+    x86_64-linux = "jcode-linux-x86_64.tar.gz";
+    aarch64-linux = "jcode-linux-aarch64.tar.gz";
+    x86_64-darwin = "jcode-macos-x86_64.tar.gz";
+    aarch64-darwin = "jcode-macos-aarch64.tar.gz";
+  };
+
+  hashes = {
+    x86_64-linux = "sha256-CyphLel8bgGubeHAz/VVs0YM+DZNGhHS+GSfwMnXoeY=";
+    aarch64-linux = "sha256-9m/7r3xMAST0XWyGFlcRRt64UJuL7vLowNdsw13am5E=";
+    x86_64-darwin = "sha256-19U8QLHhBZJuBt9aoCwPCCYW1gK70g4MMYJIzj/a1Mk=";
+    aarch64-darwin = "sha256-NiMWTVGLDJ1EOrBwUghCRLN56KM3cDfbZ9I4IiD07RQ=";
+  };
+
+  platforms = builtins.attrNames archiveName;
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src =
+    if builtins.elem system platforms then
+      fetchurl {
+        url = "https://github.com/1jehuang/jcode/releases/download/v${version}/${archiveName.${system}}";
+        hash = hashes.${system};
+      }
+    else
+      throw "jcode is not supported on ${system}";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # The release archives unpack into a flat directory without a top-level
+  # folder, so point the unpack phase at the current directory.
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    makeWrapper
+    versionCheckHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  # The release binaries link against libgcc_s.so.1. The aarch64-linux
+  # archive additionally links OpenSSL dynamically (libssl.so.3 and
+  # libcrypto.so.3); the x86_64-linux archive bundles it statically.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libgcc
+    openssl
+  ];
+
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  # The x86_64-linux archive contains a launcher script ("jcode-linux-x86_64")
+  # next to the real binary ("jcode-linux-x86_64.bin"). Every other archive
+  # contains the binary alone. Pick the binary by looking at the extracted
+  # files rather than by name, so that the layout works for all platforms.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec/jcode $out/bin
+
+    binary=""
+    for f in *; do
+      [ -f "$f" ] || continue
+      magic="$(od -An -tx1 -N4 "$f" | tr -d ' \n')"
+      case "$magic" in
+        # ELF (Linux) and the 64/32-bit Mach-O little/big endian magics (macOS).
+        7f454c46 | cffaedfe | cefaedfe | feedfacf | feedface | cafebabe)
+          binary="$f"
+          break
+          ;;
+      esac
+    done
+
+    if [ -z "$binary" ]; then
+      echo "jcode: could not find the jcode binary in the release archive" >&2
+      exit 1
+    fi
+
+    install -m755 "$binary" $out/libexec/jcode/jcode
+
+    # Wrap the real binary so that LD_LIBRARY_PATH points at its directory,
+    # mirroring the upstream launcher script. Telemetry is disabled by
+    # default: the NixOS package must not opt users into anonymous usage
+    # statistics without their consent.
+    makeWrapper $out/libexec/jcode/jcode $out/bin/jcode \
+      --prefix LD_LIBRARY_PATH : "$out/libexec/jcode" \
+      --set-default JCODE_NO_TELEMETRY 1
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgram = "${placeholder "out"}/bin/jcode";
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "High-performance coding agent harness for heavy multi-agent dev workflows";
+    homepage = "https://github.com/1jehuang/jcode";
+    changelog = "https://github.com/1jehuang/jcode/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = platforms;
+    maintainers = [ ];
+    mainProgram = "jcode";
+  };
+}
diff --git a/pkgs/by-name/jc/jcode/update.sh b/pkgs/by-name/jc/jcode/update.sh
new file mode 100755
index 000000000000..1e43a2422cf3
--- /dev/null
+++ b/pkgs/by-name/jc/jcode/update.sh
@@ -0,0 +1,82 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused coreutils nurl
+# shellcheck shell=bash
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
+fetch_hash() {
+  VER="$1"
+  ASSET="$2"
+  URL="https://github.com/1jehuang/jcode/releases/download/v${VER}/${ASSET}"
+  nurl --hash --expr "(import <nixpkgs> { }).fetchurl { url = \"$URL\"; }"
+}
+
+# Latest non-prerelease release tag.
+VERSION="$(curl -fsSL https://api.github.com/repos/1jehuang/jcode/releases/latest \
+  | sed -n 's/.*"tag_name": *"v\([^"]*\)".*/\1/p' | head -n1)"
+if [ -z "$VERSION" ]; then
+  echo "ERROR: failed to determine the latest jcode version"
+  exit 1
+fi
+
+echo "Updating jcode to ${VERSION}"
+
+X86_64_LINUX="$(fetch_hash "$VERSION" "jcode-linux-x86_64.tar.gz")"
+AARCH64_LINUX="$(fetch_hash "$VERSION" "jcode-linux-aarch64.tar.gz")"
+X86_64_DARWIN="$(fetch_hash "$VERSION" "jcode-macos-x86_64.tar.gz")"
+AARCH64_DARWIN="$(fetch_hash "$VERSION" "jcode-macos-aarch64.tar.gz")"
+
+# Replace the version and the per-platform hashes, then verify that every
+# replacement actually took: `sed -i` exits successfully even when it does
+# not match anything, which would silently leave a stale package.nix behind.
+replace() {
+  PATTERN="$1"
+  REPLACEMENT="$2"
+  DESCRIPTION="$3"
+
+  BEFORE="$(cat "$NIX_DRV")"
+
+  # The value may already be up to date, in which case the file legitimately
+  # does not change. Otherwise the substitution must have matched.
+  if ! printf '%s\n' "$BEFORE" | grep -qF "$REPLACEMENT"; then
+    sed -i "$PATTERN" "$NIX_DRV"
+
+    if [ "$(cat "$NIX_DRV")" = "$BEFORE" ]; then
+      echo "ERROR: failed to update the ${DESCRIPTION} in $NIX_DRV" >&2
+      echo "       the expected line was not found; the package file may need manual fixing" >&2
+      exit 1
+    fi
+  fi
+
+  if ! grep -qF "$REPLACEMENT" "$NIX_DRV"; then
+    echo "ERROR: failed to update the ${DESCRIPTION} in $NIX_DRV" >&2
+    echo "       the expected text was not found; the package file may need manual fixing" >&2
+    exit 1
+  fi
+}
+
+replace 's|^  version = ".*";$|  version = "'"${VERSION}"'";|' \
+  "version = \"${VERSION}\"" \
+  "version"
+
+replace_sha() {
+  SYSTEM="$1"
+  SHA="$2"
+  replace "s|^\(    ${SYSTEM} = \)\"sha256-.*\";\$|\1\"${SHA}\";|" \
+    "${SHA}" \
+    "${SYSTEM} hash"
+}
+
+replace_sha "x86_64-linux" "$X86_64_LINUX"
+replace_sha "aarch64-linux" "$AARCH64_LINUX"
+replace_sha "x86_64-darwin" "$X86_64_DARWIN"
+replace_sha "aarch64-darwin" "$AARCH64_DARWIN"
+
+echo "Done."
