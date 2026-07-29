From: "potoo0" <wqaz1413@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mihomo-tui: init at 0.6.0
Date: Wed, 29 Jul 2026 14:48:22 +0000
Message-ID: <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
In-Reply-To: <547113@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113/commits/c7c44ee0eb8ba56ab81d90af27d0e213f13ccc7a
X-GitHub-Login: potoo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-tui/package.nix | 61 ++++++++++++++++++++++++++
 pkgs/by-name/mi/mihomo-tui/update.sh   | 21 +++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/mi/mihomo-tui/package.nix
 create mode 100755 pkgs/by-name/mi/mihomo-tui/update.sh

diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
new file mode 100644
index 000000000000..7e69a66a7b13
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-tui/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cacert,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mihomo-tui";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "potoo0";
+    repo = "mihomo-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w0W0J/SsEw6go5eRcLzEbGTh4JMxlp4pWjrTddFfpvc=";
+  };
+
+  cargoHash = "sha256-wHuf+dlqAsD63gJH44w6r3+sPMJdFYxSReuqW8NCyng=";
+
+  env = {
+    # nixpkgs adds target-specific rustflags, which take precedence over
+    # the build.rustflags in the upstream .cargo/config.toml.
+    RUSTFLAGS = "--cfg tokio_unstable";
+
+    # build.rs requires Git describe metadata to generate the --version information.
+    VERGEN_GIT_DESCRIBE = "v${finalAttrs.version}";
+    VERGEN_BUILD_DATE = "2026-10-31";
+    VERGEN_DEFAULT_ON_ERROR = "1";
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+  # `--version` initializes the config directory and requires a writable home.
+  versionCheckKeepEnvironment = [ "HOME" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Simple TUI dashboard for monitoring and managing Mihomo via its REST API";
+    homepage = "https://github.com/potoo0/mihomo-tui";
+    changelog = "https://github.com/potoo0/mihomo-tui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ potoo0 ];
+    mainProgram = "mihomo-tui";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/mi/mihomo-tui/update.sh b/pkgs/by-name/mi/mihomo-tui/update.sh
new file mode 100755
index 000000000000..677ab1d50b6a
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-tui/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+scriptDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
+
+release="$(
+  curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    https://api.github.com/repos/potoo0/mihomo-tui/releases/latest
+)"
+
+version="$(jq -er '.tag_name | ltrimstr("v")' <<< "$release")"
+buildDate="$(jq -er '.published_at | split("T")[0]' <<< "$release")"
+
+sed -i \
+  's#VERGEN_BUILD_DATE = "[^"]*"#VERGEN_BUILD_DATE = "'"$buildDate"'"#' \
+  "$scriptDir/package.nix"
+
+# Update the package version, source hash, and Cargo dependency hash.
+nix-update mihomo-tui --version "$version"
