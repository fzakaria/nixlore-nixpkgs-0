From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] radicle-ci-broker: init at 0.21.0
Date: Sat, 11 Oct 2025 19:30:19 +0000
Message-ID: <451097.patch.5e270dfe22e6@nixpkgs.nixlore.dev>
In-Reply-To: <451097@nixpkgs.nixlore.dev>
References: <451097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451097/commits/5e270dfe22e608e83b7ee96b7d0e401b9fc8694c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a70845186c7b335de8e54e1962ab96b7ebe355d)
---
 pkgs/by-name/ra/radicle-ci-broker/package.nix | 73 +++++++++++++++++++
 pkgs/by-name/ra/radicle-ci-broker/update.sh   | 18 +++++
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/ra/radicle-ci-broker/package.nix
 create mode 100755 pkgs/by-name/ra/radicle-ci-broker/update.sh

diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
new file mode 100644
index 000000000000..e41d41e3724d
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-ci-broker/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromRadicle,
+  stdenv,
+  jq,
+  gitMinimal,
+  sqlite,
+  radicle-node,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "radicle-ci-broker";
+  version = "0.21.0";
+
+  src = fetchFromRadicle {
+    seed = "seed.radicle.xyz";
+    repo = "zwTxygwuz5LDGBq255RA2CbNGrz8";
+    node = "z6MkgEMYod7Hxfy9qCvDv5hYHkZ4ciWmLFgfvm3Wn1b2w2FV";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c0Qo6dnR9rP4mLXODkNZp+AnhKS0tqJeh1KgzfHBRV4=";
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse --short HEAD > $out/.git_head
+      rm -rf $out/.git
+    '';
+  };
+
+  cargoHash = "sha256-9MkZh1hlHgLC9rGmLx5ehtLtZfhXsCqrJrCJNr1edBU=";
+
+  postPatch = ''
+    substituteInPlace build.rs \
+      --replace-fail "let hash = " "let hash = \"$(<$src/.git_head)\"; "
+  '';
+
+  preCheck = ''
+    ln -s "$PWD/target/${stdenv.hostPlatform.rust.rustcTarget}/$cargoBuildType" target/debug
+  '';
+
+  nativeCheckInputs = [
+    jq
+    gitMinimal
+    sqlite
+    radicle-node
+  ];
+
+  checkFlags = [
+    "--skip=acceptance_criteria_for_upgrades"
+    "--skip=logs_adapter_stderr_output"
+    "--skip=process_queued_events"
+    "--skip=runs_adapter_with_configuration"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/cib";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Radicle CI broker";
+    homepage = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8";
+    changelog = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8/tree/NEWS.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "cib";
+  };
+})
diff --git a/pkgs/by-name/ra/radicle-ci-broker/update.sh b/pkgs/by-name/ra/radicle-ci-broker/update.sh
new file mode 100755
index 000000000000..1438e6cd9a70
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-ci-broker/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnused gitMinimal nix-update
+
+set -euo pipefail
+
+dirname="$(dirname "${BASH_SOURCE[0]}")"
+
+url=$(nix-instantiate --eval --raw -A radicle-ci-broker.src.url)
+old_node=$(nix-instantiate --eval --raw -A radicle-ci-broker.src.node)
+
+ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/v*' \
+  | cut -f2 | grep -Ev '\^\{\}$' | sort -t/ -k6rV | head -1)
+[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/v([^/]+)$ ]]
+new_node="${BASH_REMATCH[1]}"
+version="${BASH_REMATCH[2]}"
+
+sed -i "s/${old_node}/${new_node}/g" "${dirname}/package.nix"
+nix-update --version="$version" radicle-ci-broker
