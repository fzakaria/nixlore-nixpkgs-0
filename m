From: "djmaze" <7229+djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] microsandbox: init at 0.7.6
Date: Sat, 03 Oct 2026 23:30:39 +0000
Message-ID: <569991.patch.f28d3367f9bd@nixpkgs.nixlore.dev>
In-Reply-To: <569991@nixpkgs.nixlore.dev>
References: <569991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569991/commits/f28d3367f9bde14f8189ddd8999f2234106266a6
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the upstream release bundles. A source build would need a
musl-static agentd plus a compiled kernel firmware from
superradcompany/libkrunfw 5.6.1, and nixpkgs only carries libkrunfw 5.5.0.

The bundle installs as bin/msb with lib/libkrunfw.so.5.6.1 beside it,
which is the layout msb searches when it resolves the firmware.
autoPatchelf runs from postFixup so the shell completions can be
generated from a binary that already has an interpreter and an RPATH.
dontStrip keeps the macOS ad-hoc signature and its hypervisor entitlement
intact.

Assisted-by: DeepSeek Harness (local/qwen3.8-flash-next-strata)
---
 pkgs/by-name/mi/microsandbox/package.nix | 102 +++++++++++++++++++++++
 pkgs/by-name/mi/microsandbox/sources.nix |  26 ++++++
 pkgs/by-name/mi/microsandbox/update.sh   |  57 +++++++++++++
 3 files changed, 185 insertions(+)
 create mode 100644 pkgs/by-name/mi/microsandbox/package.nix
 create mode 100644 pkgs/by-name/mi/microsandbox/sources.nix
 create mode 100644 pkgs/by-name/mi/microsandbox/update.sh

diff --git a/pkgs/by-name/mi/microsandbox/package.nix b/pkgs/by-name/mi/microsandbox/package.nix
new file mode 100644
index 000000000000..fbf68f97ed63
--- /dev/null
+++ b/pkgs/by-name/mi/microsandbox/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  autoPatchelfHook,
+  fetchurl,
+  installShellFiles,
+  libcap_ng,
+  versionCheckHook,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  sources = import ./sources.nix { inherit fetchurl; };
+
+  source = sources.${system} or (throw "microsandbox is not available for ${system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "microsandbox";
+
+  # Upstream publishes one audited bundle per platform. Each contains the msb
+  # CLI with the guest agentd embedded, and the matching libkrunfw firmware.
+  # Building libkrunfw here would mean compiling their kernel fork
+  # superradcompany/libkrunfw 5.6.1. nixpkgs only carries libkrunfw 5.5.0.
+  inherit (source) version src;
+
+  sourceRoot = ".";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # The bundle arrives linked. On macOS it is ad-hoc signed with the hypervisor
+  # entitlement, and stripping breaks that signature.
+  dontStrip = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  # msb needs libcap-ng and libgcc_s at runtime. autoPatchelfHook only searches
+  # the dependencies of the derivation, so libgcc_s has to be named.
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libcap_ng
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 msb "$out/bin/msb"
+    ln -s msb "$out/bin/microsandbox"
+
+    # msb looks for the firmware next to the executable it was started from, or
+    # in ../lib. This layout matches the upstream ~/.microsandbox install, so
+    # msb does not fetch the firmware at runtime.
+    mkdir -p "$out/lib"
+    install -m644 libkrunfw.* "$out/lib/"
+
+    runHook postInstall
+  '';
+
+  # autoPatchelfHook registers in postFixupHooks, which run after the postFixup
+  # script. Running it here first means the completions come from a binary that
+  # already has an interpreter and an RPATH.
+  dontAutoPatchelf = true;
+
+  postFixup =
+    lib.optionalString
+      (stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      ''
+        autoPatchelf "$out"
+      ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+
+      installShellCompletion --cmd msb \
+        --bash <("$out/bin/msb" completion bash) \
+        --zsh <("$out/bin/msb" completion zsh) \
+        --fish <("$out/bin/msb" completion fish)
+    '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    changelog = "https://github.com/superradcompany/microsandbox/releases/tag/v${finalAttrs.version}";
+    description = "Fast, local microVMs for running untrusted code";
+    homepage = "https://microsandbox.dev";
+    license = with lib.licenses; [ asl20 ];
+    mainProgram = "msb";
+    maintainers = with lib.maintainers; [ djmaze ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/mi/microsandbox/sources.nix b/pkgs/by-name/mi/microsandbox/sources.nix
new file mode 100644
index 000000000000..18dd5067f144
--- /dev/null
+++ b/pkgs/by-name/mi/microsandbox/sources.nix
@@ -0,0 +1,26 @@
+# Generated by ./update.sh. Do not edit by hand.
+# Last updated: 2026-10-04
+{ fetchurl }:
+{
+  x86_64-linux = {
+    version = "0.7.6";
+    src = fetchurl {
+      url = "https://github.com/superradcompany/microsandbox/releases/download/v0.7.6/microsandbox-linux-x86_64.tar.gz";
+      hash = "sha256-2qacamRCibu374ib2GL/unrN35NNReck+hYO3NmlQOA=";
+    };
+  };
+  aarch64-linux = {
+    version = "0.7.6";
+    src = fetchurl {
+      url = "https://github.com/superradcompany/microsandbox/releases/download/v0.7.6/microsandbox-linux-aarch64.tar.gz";
+      hash = "sha256-R+R4dCOxL1byQRn2V8VJdLGGnAhTs9eghzFXZo0pqgM=";
+    };
+  };
+  aarch64-darwin = {
+    version = "0.7.6";
+    src = fetchurl {
+      url = "https://github.com/superradcompany/microsandbox/releases/download/v0.7.6/microsandbox-darwin-aarch64.tar.gz";
+      hash = "sha256-pPFyL+5kYNTigT5itg2uTAkgIdgSC3qqnC9LVnnZfYk=";
+    };
+  };
+}
diff --git a/pkgs/by-name/mi/microsandbox/update.sh b/pkgs/by-name/mi/microsandbox/update.sh
new file mode 100644
index 000000000000..9dc9a7a22bac
--- /dev/null
+++ b/pkgs/by-name/mi/microsandbox/update.sh
@@ -0,0 +1,57 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash --pure -p cacert curl jq nix
+
+set -euo pipefail
+
+cd "$(readlink -e "$(dirname "${BASH_SOURCE[0]}")")"
+
+repo="superradcompany/microsandbox"
+
+version=$(curl -sfL "https://api.github.com/repos/$repo/releases/latest" | jq -r .tag_name)
+version=${version#v}
+if [[ -z "$version" || "$version" == "null" ]]; then
+  echo "could not determine the latest release" >&2
+  exit 1
+fi
+
+# Upstream publishes one audited bundle per supported platform.
+systems=(x86_64-linux aarch64-linux aarch64-darwin)
+assets=(microsandbox-linux-x86_64.tar.gz microsandbox-linux-aarch64.tar.gz microsandbox-darwin-aarch64.tar.gz)
+
+# Check that the release carries every bundle before rewriting sources.nix.
+checksums=$(curl -sfL "https://github.com/$repo/releases/download/v$version/checksums.sha256")
+for asset in "${assets[@]}"; do
+  grep -qF "  $asset" <<<"$checksums" || {
+    echo "release v$version has no $asset" >&2
+    exit 1
+  }
+done
+
+tmp=$(mktemp)
+trap 'rm -f "$tmp"' EXIT
+
+{
+  echo "# Generated by ./update.sh. Do not edit by hand."
+  echo "# Last updated: $(date +%F)"
+  echo '{ fetchurl }:'
+  echo '{'
+  for i in "${!systems[@]}"; do
+    system=${systems[$i]}
+    asset=${assets[$i]}
+    url="https://github.com/$repo/releases/download/v$version/$asset"
+
+    hash=$(nix-prefetch-url "$url")
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$hash")
+
+    echo "  $system = {"
+    echo "    version = \"$version\";"
+    echo "    src = fetchurl {"
+    echo "      url = \"$url\";"
+    echo "      hash = \"$hash\";"
+    echo "    };"
+    echo "  };"
+  done
+  echo '}'
+} >"$tmp"
+
+mv "$tmp" sources.nix
