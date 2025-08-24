From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] radicle-native-ci: init at 0.11.1
Date: Sun, 24 Aug 2025 21:36:21 +0000
Message-ID: <436583.patch.cd2090d9d12f@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583/commits/cd2090d9d12f9b0da4bf814d5166101dda3e038a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-native-ci/package.nix | 53 +++++++++++++++++++
 pkgs/by-name/ra/radicle-native-ci/update.sh   | 18 +++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ra/radicle-native-ci/package.nix
 create mode 100755 pkgs/by-name/ra/radicle-native-ci/update.sh

diff --git a/pkgs/by-name/ra/radicle-native-ci/package.nix b/pkgs/by-name/ra/radicle-native-ci/package.nix
new file mode 100644
index 000000000000..6fb5de3a329b
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-native-ci/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromRadicle,
+  radicle-node,
+  gitMinimal,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "radicle-native-ci";
+  version = "0.11.1";
+
+  src = fetchFromRadicle {
+    seed = "seed.radicle.xyz";
+    repo = "z3qg5TKmN83afz2fj9z3fQjU8vaYE";
+    node = "z6MkgEMYod7Hxfy9qCvDv5hYHkZ4ciWmLFgfvm3Wn1b2w2FV";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OjQBq4QopT4dr1/z73fqlGLjQIjUY51/II9m2qQMW1w=";
+  };
+
+  cargoHash = "sha256-zyEdlAXaooEkxD4aZ1poIUX3OwXtP4nFAyOWJDdw1p8=";
+
+  preCheck = ''
+    git config --global user.name nixbld
+    git config --global user.email nixbld@example.com
+  '';
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    radicle-node
+    gitMinimal
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Radicle CI adapter for native CI";
+    homepage = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z3qg5TKmN83afz2fj9z3fQjU8vaYE";
+    changelog = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z3qg5TKmN83afz2fj9z3fQjU8vaYE/tree/NEWS.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "radicle-native-ci";
+  };
+})
diff --git a/pkgs/by-name/ra/radicle-native-ci/update.sh b/pkgs/by-name/ra/radicle-native-ci/update.sh
new file mode 100755
index 000000000000..2f31852ae34b
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-native-ci/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnused gitMinimal nix-update
+
+set -euo pipefail
+
+dirname="$(dirname "${BASH_SOURCE[0]}")"
+
+url=$(nix-instantiate --eval --raw -A radicle-native-ci.src.url)
+old_node=$(nix-instantiate --eval --raw -A radicle-native-ci.src.node)
+
+ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/v*' \
+  | cut -f2 | grep -Ev '\^\{\}$' | sort -t/ -k6rV | head -1)
+[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/v([^/]+)$ ]]
+new_node="${BASH_REMATCH[1]}"
+version="${BASH_REMATCH[2]}"
+
+sed -i "s/${old_node}/${new_node}/g" "${dirname}/package.nix"
+nix-update --version="$version" radicle-native-ci
