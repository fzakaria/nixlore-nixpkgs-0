From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli: wrap in an FHS environment to fix the embedded bun
Date: Fri, 24 Jul 2026 22:58:50 +0000
Message-ID: <545426.patch.54db79781acd@nixpkgs.nixlore.dev>
In-Reply-To: <545426@nixpkgs.nixlore.dev>
References: <545426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545426/commits/54db79781acdb80ec39c8e315966e3504b58c94f
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new kiro-cli TUI extracts an embedded, generic-glibc `bun` to
~/.local/share/kiro-cli/ on first run and exec()s it. Its interpreter
(/lib64/ld-linux-x86-64.so.2) does not exist on NixOS, so the TUI fails
to start.

Split the package into an autoPatchelf'd `unwrapped` derivation and, on
Linux, wrap each command in a minimal buildFHSEnv that provides the
standard loader plus libstdc++/libgcc_s. The extracted bun then runs
unmodified — no build-time execution and no patching of the extracted
asset. Darwin ships a normal .app bundle and is unaffected, so it keeps
using the unwrapped derivation.

This also introduces a `kiro-cli-unwrapped`.

Fixes #516857.

Based on the feedback in #532447, and replaces that PR.

Assisted-by: Claude Code, Claude Opus 4.8
---
 .../by-name/ki/kiro-cli-unwrapped/package.nix | 105 ++++++++++++
 pkgs/by-name/ki/kiro-cli-unwrapped/update.sh  |  74 +++++++++
 pkgs/by-name/ki/kiro-cli/package.nix          | 156 ++++++------------
 pkgs/by-name/ki/kiro-cli/update.sh            |  74 ---------
 4 files changed, 234 insertions(+), 175 deletions(-)
 create mode 100644 pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
 create mode 100755 pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
 delete mode 100755 pkgs/by-name/ki/kiro-cli/update.sh

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
new file mode 100644
index 000000000000..468ce2b5192b
--- /dev/null
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  undmg,
+  versionCheckHook,
+  xz,
+  bzip2,
+}:
+
+# The raw upstream binaries, autoPatchelf'd so kiro-cli itself runs on NixOS.
+# This is enough for --version/--help and most of the CLI. The one thing it
+# does NOT fix is the new TUI: on first `--tui` run kiro-cli-chat extracts an
+# embedded, generic-glibc `bun` (interpreter /lib64/ld-linux-x86-64.so.2) to
+# ~/.local/share/kiro-cli/ and exec()s it, which fails on NixOS (#516857).
+# That is handled by the kiro-cli package, which wraps this one in an FHS env.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kiro-cli-unwrapped";
+  version = "2.16.1";
+
+  __structuredAttrs = true;
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
+        hash = "sha256-OTYzyZH6q172iLKqDdQgSByrf8oxLNhjkjwyh+mHS4I=";
+      };
+      aarch64-linux = fetchurl {
+        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
+        hash = "sha256-hBO2IHJ4B0c3TAkyFHAi4pByXpNNRh5DC1rhKnPzOyM=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/Kiro%20CLI.dmg";
+        hash = "sha256-X86c+dymp08MUpFRdqZCH1lI5pA4E6+QSAxrciyyDTI=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  sourceRoot = if stdenv.hostPlatform.isDarwin then "Kiro CLI.app" else "kirocli";
+
+  strictDeps = true;
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      autoPatchelfHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      undmg
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    xz
+    bzip2
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 bin/kiro-cli      -t $out/bin
+    install -Dm755 bin/kiro-cli-chat -t $out/bin
+    install -Dm755 bin/kiro-cli-term -t $out/bin
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin $out/Applications
+    cp -r "../Kiro CLI.app" "$out/Applications/"
+    ln -s "$out/Applications/Kiro CLI.app/Contents/MacOS/kiro-cli" $out/bin/kiro-cli
+    for bin in kiro-cli-chat kiro-cli-term; do
+      if [[ -e "$out/Applications/Kiro CLI.app/Contents/MacOS/$bin" ]]; then
+        ln -s "$out/Applications/Kiro CLI.app/Contents/MacOS/$bin" "$out/bin/$bin"
+      fi
+    done
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Command-line interface for Kiro, an agentic IDE";
+    homepage = "https://kiro.dev";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      jamesward
+      pmw
+    ];
+    mainProgram = "kiro-cli";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh b/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
new file mode 100755
index 000000000000..bedf83491dfc
--- /dev/null
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/update.sh
@@ -0,0 +1,74 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix coreutils
+
+set -euo pipefail
+
+MANIFEST_URL="https://desktop-release.q.us-east-1.amazonaws.com/latest/manifest.json"
+PACKAGE_DIR="$(dirname "$0")"
+PACKAGE_NIX="$PACKAGE_DIR/package.nix"
+
+manifest=$(curl -fsSL "$MANIFEST_URL")
+latest_version=$(echo "$manifest" | jq -r '.version')
+current_version=$(grep -Po '^\s+version\s*=\s*"\K[0-9.]+' "$PACKAGE_NIX" | head -1)
+
+if [[ "$latest_version" == "$current_version" ]]; then
+    echo "kiro-cli is already up to date at version $current_version"
+    exit 0
+fi
+
+echo "Updating kiro-cli from $current_version to $latest_version"
+
+get_linux_hash() {
+    local arch="$1"
+    echo "$manifest" | jq -r --arg arch "$arch" '
+        .packages[] |
+        select(.os == "linux" and .fileType == "tarGz" and .variant == "headless" and .architecture == $arch and (.targetTriple | contains("musl") | not)) |
+        .sha256
+    '
+}
+
+get_darwin_hash() {
+    echo "$manifest" | jq -r '
+        .packages[] |
+        select(.os == "macos" and .fileType == "dmg") |
+        .sha256
+    '
+}
+
+hex_to_sri() {
+    local hex="$1"
+    nix hash convert --to sri --hash-algo sha256 "$hex"
+}
+
+x86_64_linux_hex=$(get_linux_hash "x86_64")
+aarch64_linux_hex=$(get_linux_hash "aarch64")
+darwin_hex=$(get_darwin_hash)
+
+if [[ -z "$x86_64_linux_hex" || -z "$aarch64_linux_hex" || -z "$darwin_hex" ]]; then
+    echo "Error: Could not find all hashes in manifest"
+    echo "  x86_64-linux: $x86_64_linux_hex"
+    echo "  aarch64-linux: $aarch64_linux_hex"
+    echo "  darwin: $darwin_hex"
+    exit 1
+fi
+
+x86_64_linux_hash=$(hex_to_sri "$x86_64_linux_hex")
+aarch64_linux_hash=$(hex_to_sri "$aarch64_linux_hex")
+darwin_hash=$(hex_to_sri "$darwin_hex")
+
+echo "x86_64-linux hash: $x86_64_linux_hash"
+echo "aarch64-linux hash: $aarch64_linux_hash"
+echo "darwin hash: $darwin_hash"
+
+# Get current hashes from package.nix
+current_x86_hash=$(grep -A2 'x86_64-linux = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
+current_aarch64_hash=$(grep -A2 'aarch64-linux = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
+current_darwin_hash=$(grep -A2 'aarch64-darwin = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
+
+# Update version and hashes
+sed -i "s|version = \"$current_version\"|version = \"$latest_version\"|" "$PACKAGE_NIX"
+sed -i "s|$current_x86_hash|$x86_64_linux_hash|" "$PACKAGE_NIX"
+sed -i "s|$current_aarch64_hash|$aarch64_linux_hash|" "$PACKAGE_NIX"
+sed -i "s|$current_darwin_hash|$darwin_hash|" "$PACKAGE_NIX"
+
+echo "Updated kiro-cli to version $latest_version"
diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix
index 58ead9fb16a8..233b48779c11 100644
--- a/pkgs/by-name/ki/kiro-cli/package.nix
+++ b/pkgs/by-name/ki/kiro-cli/package.nix
@@ -1,14 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  makeBinaryWrapper,
-  undmg,
-  versionCheckHook,
-  xz,
-  bzip2,
-  wl-clipboard,
+  buildFHSEnv,
+  symlinkJoin,
+  testers,
+  kiro-cli-unwrapped,
   # On Wayland, kiro-cli shells out to wl-clipboard (wl-copy/wl-paste) for
   # clipboard access. Enabling this puts wl-clipboard on the runtime PATH so
   # clipboard support works out of the box under Wayland sessions. Has no
@@ -17,100 +13,58 @@
 }:
 
 let
-  inherit (stdenv.hostPlatform) system;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kiro-cli";
-  version = "2.16.1";
-
-  src =
-    {
-      x86_64-linux = fetchurl {
-        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-OTYzyZH6q172iLKqDdQgSByrf8oxLNhjkjwyh+mHS4I=";
-      };
-      aarch64-linux = fetchurl {
-        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-hBO2IHJ4B0c3TAkyFHAi4pByXpNNRh5DC1rhKnPzOyM=";
-      };
-      aarch64-darwin = fetchurl {
-        url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/Kiro%20CLI.dmg";
-        hash = "sha256-X86c+dymp08MUpFRdqZCH1lI5pA4E6+QSAxrciyyDTI=";
-      };
-    }
-    .${system} or (throw "Unsupported system: ${system}");
-
-  sourceRoot = if stdenv.hostPlatform.isDarwin then "Kiro CLI.app" else "kirocli";
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      autoPatchelfHook
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isLinux && waylandSupport) [
-      makeBinaryWrapper
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      undmg
-    ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    stdenv.cc.cc.lib
-    xz
-    bzip2
-  ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  dontConfigure = true;
-  dontBuild = true;
+  inherit (kiro-cli-unwrapped) version meta;
 
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm755 bin/kiro-cli -t $out/bin
-    install -Dm755 bin/kiro-cli-chat $out/bin/kiro-cli-chat
-    install -Dm755 bin/kiro-cli-term $out/bin/kiro-cli-term
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isLinux && waylandSupport) ''
-    for bin in kiro-cli kiro-cli-chat kiro-cli-term; do
-      wrapProgram $out/bin/$bin \
-        --suffix PATH : ${lib.makeBinPath [ wl-clipboard ]}
-    done
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin $out/Applications
-    cp -r "../Kiro CLI.app" "$out/Applications/"
-    ln -s "$out/Applications/Kiro CLI.app/Contents/MacOS/kiro-cli" $out/bin/kiro-cli
-    for bin in kiro-cli-chat kiro-cli-term; do
-      if [[ -e "$out/Applications/Kiro CLI.app/Contents/MacOS/$bin" ]]; then
-        ln -s "$out/Applications/Kiro CLI.app/Contents/MacOS/$bin" "$out/bin/$bin"
-      fi
-    done
-  ''
-  + ''
-    runHook postInstall
-  '';
+  # Each of kiro-cli's user-facing commands, run inside a minimal FHS sandbox.
+  # The sandbox provides a standard /lib64/ld-linux-x86-64.so.2 plus libgcc_s/
+  # libstdc++ (via stdenv.cc.cc.lib), so the generic-glibc `bun` that
+  # kiro-cli-chat extracts at runtime just works — no binary patching of the
+  # extracted asset, and no build-time execution of the tool.
+  fhsFor =
+    executableName:
+    buildFHSEnv {
+      pname = executableName;
+      inherit version;
+      inherit executableName;
+      runScript = executableName;
 
-  passthru.updateScript = ./update.sh;
+      targetPkgs =
+        pkgs:
+        [
+          kiro-cli-unwrapped
+          pkgs.stdenv.cc.cc.lib # libstdc++.so.6, libgcc_s.so.1 for the extracted bun
+        ]
+        ++ lib.optional waylandSupport pkgs.wl-clipboard;
 
-  meta = {
-    description = "Command-line interface for Kiro, an agentic IDE";
-    homepage = "https://kiro.dev";
-    license = lib.licenses.unfree;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      jamesward
-      pmw
-    ];
-    mainProgram = "kiro-cli";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
+      meta = meta // {
+        mainProgram = executableName;
+      };
+    };
+in
+# Darwin ships a normal .app bundle with no embedded-bun problem, so it needs
+# no FHS sandbox; hand back the unwrapped derivation under the public name.
+if stdenv.hostPlatform.isLinux then
+  symlinkJoin {
+    name = "kiro-cli-${version}";
+    # Preserve the strictDeps = true that the unwrapped derivation exposes, so
+    # the top-level attribute keeps it too (nixpkgs-vet NPV-165).
+    strictDeps = true;
+    paths = map fhsFor [
+      "kiro-cli"
+      "kiro-cli-chat"
+      "kiro-cli-term"
     ];
-  };
-})
+    passthru = {
+      unwrapped = kiro-cli-unwrapped;
+      tests.version = testers.testVersion {
+        # The FHS wrapper needs user namespaces (bubblewrap), which aren't
+        # available in the Nix build sandbox, so exercise the unwrapped binary
+        # the wrapper ultimately execs.
+        package = kiro-cli-unwrapped;
+        inherit version;
+      };
+    };
+    inherit meta;
+  }
+else
+  kiro-cli-unwrapped.overrideAttrs { pname = "kiro-cli"; }
diff --git a/pkgs/by-name/ki/kiro-cli/update.sh b/pkgs/by-name/ki/kiro-cli/update.sh
deleted file mode 100755
index bedf83491dfc..000000000000
--- a/pkgs/by-name/ki/kiro-cli/update.sh
+++ /dev/null
@@ -1,74 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix coreutils
-
-set -euo pipefail
-
-MANIFEST_URL="https://desktop-release.q.us-east-1.amazonaws.com/latest/manifest.json"
-PACKAGE_DIR="$(dirname "$0")"
-PACKAGE_NIX="$PACKAGE_DIR/package.nix"
-
-manifest=$(curl -fsSL "$MANIFEST_URL")
-latest_version=$(echo "$manifest" | jq -r '.version')
-current_version=$(grep -Po '^\s+version\s*=\s*"\K[0-9.]+' "$PACKAGE_NIX" | head -1)
-
-if [[ "$latest_version" == "$current_version" ]]; then
-    echo "kiro-cli is already up to date at version $current_version"
-    exit 0
-fi
-
-echo "Updating kiro-cli from $current_version to $latest_version"
-
-get_linux_hash() {
-    local arch="$1"
-    echo "$manifest" | jq -r --arg arch "$arch" '
-        .packages[] |
-        select(.os == "linux" and .fileType == "tarGz" and .variant == "headless" and .architecture == $arch and (.targetTriple | contains("musl") | not)) |
-        .sha256
-    '
-}
-
-get_darwin_hash() {
-    echo "$manifest" | jq -r '
-        .packages[] |
-        select(.os == "macos" and .fileType == "dmg") |
-        .sha256
-    '
-}
-
-hex_to_sri() {
-    local hex="$1"
-    nix hash convert --to sri --hash-algo sha256 "$hex"
-}
-
-x86_64_linux_hex=$(get_linux_hash "x86_64")
-aarch64_linux_hex=$(get_linux_hash "aarch64")
-darwin_hex=$(get_darwin_hash)
-
-if [[ -z "$x86_64_linux_hex" || -z "$aarch64_linux_hex" || -z "$darwin_hex" ]]; then
-    echo "Error: Could not find all hashes in manifest"
-    echo "  x86_64-linux: $x86_64_linux_hex"
-    echo "  aarch64-linux: $aarch64_linux_hex"
-    echo "  darwin: $darwin_hex"
-    exit 1
-fi
-
-x86_64_linux_hash=$(hex_to_sri "$x86_64_linux_hex")
-aarch64_linux_hash=$(hex_to_sri "$aarch64_linux_hex")
-darwin_hash=$(hex_to_sri "$darwin_hex")
-
-echo "x86_64-linux hash: $x86_64_linux_hash"
-echo "aarch64-linux hash: $aarch64_linux_hash"
-echo "darwin hash: $darwin_hash"
-
-# Get current hashes from package.nix
-current_x86_hash=$(grep -A2 'x86_64-linux = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
-current_aarch64_hash=$(grep -A2 'aarch64-linux = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
-current_darwin_hash=$(grep -A2 'aarch64-darwin = fetchurl' "$PACKAGE_NIX" | grep -Po 'hash = "\K[^"]+')
-
-# Update version and hashes
-sed -i "s|version = \"$current_version\"|version = \"$latest_version\"|" "$PACKAGE_NIX"
-sed -i "s|$current_x86_hash|$x86_64_linux_hash|" "$PACKAGE_NIX"
-sed -i "s|$current_aarch64_hash|$aarch64_linux_hash|" "$PACKAGE_NIX"
-sed -i "s|$current_darwin_hash|$darwin_hash|" "$PACKAGE_NIX"
-
-echo "Updated kiro-cli to version $latest_version"
