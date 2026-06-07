From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] teos: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:17 +0000
Message-ID: <529310.patch.4bcb6f45494e@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/4bcb6f45494eab4ea049652eb6b6c7bf9bcffcae
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/blockchains/teos/default.nix | 50 -------------------
 pkgs/applications/blockchains/teos/update.sh  | 30 -----------
 pkgs/by-name/te/teos/package.nix              | 41 +++++++++++++++
 pkgs/by-name/te/teos/update.sh                | 30 +++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 71 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/teos/default.nix
 delete mode 100755 pkgs/applications/blockchains/teos/update.sh
 create mode 100644 pkgs/by-name/te/teos/package.nix
 create mode 100755 pkgs/by-name/te/teos/update.sh

diff --git a/pkgs/applications/blockchains/teos/default.nix b/pkgs/applications/blockchains/teos/default.nix
deleted file mode 100644
index fefef995a6ce..000000000000
--- a/pkgs/applications/blockchains/teos/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  protobuf,
-  rustfmt,
-  pkg-config,
-  openssl,
-}:
-
-let
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "talaia-labs";
-    repo = "rust-teos";
-    rev = "v${version}";
-    hash = "sha256-UrzH9xmhVq12TcSUQ1AihCG1sNGcy/N8LDsZINVKFkY=";
-  };
-
-  meta = {
-    homepage = "https://github.com/talaia-labs/rust-teos";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ seberm ];
-  };
-  updateScript = ./update.sh;
-in
-{
-  teos = rustPlatform.buildRustPackage {
-    pname = "teos";
-    inherit version src;
-
-    cargoHash = "sha256-lod5I94T4wGwXEDtvh2AyaDYM0byCfaSBP8emKV7+3M=";
-
-    buildAndTestSubdir = "teos";
-
-    nativeBuildInputs = [
-      protobuf
-      rustfmt
-    ];
-
-    passthru.updateScript = updateScript;
-
-    __darwinAllowLocalNetworking = true;
-
-    meta = meta // {
-      description = "Lightning watchtower compliant with BOLT13, written in Rust";
-    };
-  };
-}
diff --git a/pkgs/applications/blockchains/teos/update.sh b/pkgs/applications/blockchains/teos/update.sh
deleted file mode 100755
index 5dae537abd0c..000000000000
--- a/pkgs/applications/blockchains/teos/update.sh
+++ /dev/null
@@ -1,30 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils curl jq git gnupg common-updater-scripts
-set -euo pipefail
-
-# Fetch latest release, update derivation
-scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
-nixpkgs=$(realpath "$scriptDir"/../../../..)
-
-oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).teos.version" | tr -d '"')
-version=$(curl -s --show-error "https://api.github.com/repos/talaia-labs/rust-teos/releases/latest" | jq -r '.tag_name' | tail -c +2)
-
-if [[ $version == $oldVersion ]]; then
-  echo "Already at latest version $version"
-  exit 0
-fi
-echo "New version: $version"
-
-tmpdir=$(mktemp -d /tmp/teos.XXX)
-repo="${tmpdir}/repo"
-trap 'rm -rf $tmpdir' EXIT
-
-git clone --depth 1 --branch "v${version}" -c advice.detachedHead=false 'https://github.com/talaia-labs/rust-teos' "$repo"
-git -C "$repo" checkout "tags/v${version}"
-
-rm -rf "${repo}/.git"
-hashcheck=$(nix --extra-experimental-features nix-command hash path "$repo")
-
-(cd "$nixpkgs" && update-source-version teos "$version" "$hashcheck" && update-source-version teos --ignore-same-version --source-key=cargoDeps)
-echo
-echo "rust-teos: $oldVersion -> $version"
diff --git a/pkgs/by-name/te/teos/package.nix b/pkgs/by-name/te/teos/package.nix
new file mode 100644
index 000000000000..707d9adc2949
--- /dev/null
+++ b/pkgs/by-name/te/teos/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+  rustfmt,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "teos";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "talaia-labs";
+    repo = "rust-teos";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UrzH9xmhVq12TcSUQ1AihCG1sNGcy/N8LDsZINVKFkY=";
+  };
+
+  cargoHash = "sha256-lod5I94T4wGwXEDtvh2AyaDYM0byCfaSBP8emKV7+3M=";
+
+  buildAndTestSubdir = "teos";
+
+  nativeBuildInputs = [
+    protobuf
+    rustfmt
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    homepage = "https://github.com/talaia-labs/rust-teos";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ seberm ];
+    description = "Lightning watchtower compliant with BOLT13, written in Rust";
+  };
+})
diff --git a/pkgs/by-name/te/teos/update.sh b/pkgs/by-name/te/teos/update.sh
new file mode 100755
index 000000000000..5dae537abd0c
--- /dev/null
+++ b/pkgs/by-name/te/teos/update.sh
@@ -0,0 +1,30 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils curl jq git gnupg common-updater-scripts
+set -euo pipefail
+
+# Fetch latest release, update derivation
+scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
+nixpkgs=$(realpath "$scriptDir"/../../../..)
+
+oldVersion=$(nix-instantiate --eval -E "(import \"$nixpkgs\" { config = {}; overlays = []; }).teos.version" | tr -d '"')
+version=$(curl -s --show-error "https://api.github.com/repos/talaia-labs/rust-teos/releases/latest" | jq -r '.tag_name' | tail -c +2)
+
+if [[ $version == $oldVersion ]]; then
+  echo "Already at latest version $version"
+  exit 0
+fi
+echo "New version: $version"
+
+tmpdir=$(mktemp -d /tmp/teos.XXX)
+repo="${tmpdir}/repo"
+trap 'rm -rf $tmpdir' EXIT
+
+git clone --depth 1 --branch "v${version}" -c advice.detachedHead=false 'https://github.com/talaia-labs/rust-teos' "$repo"
+git -C "$repo" checkout "tags/v${version}"
+
+rm -rf "${repo}/.git"
+hashcheck=$(nix --extra-experimental-features nix-command hash path "$repo")
+
+(cd "$nixpkgs" && update-source-version teos "$version" "$hashcheck" && update-source-version teos --ignore-same-version --source-key=cargoDeps)
+echo
+echo "rust-teos: $oldVersion -> $version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdc3d31f9367..e5b183bf0ad0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10234,10 +10234,6 @@ with pkgs;
 
   pycoin = with python3Packages; toPythonApplication pycoin;
 
-  inherit (callPackages ../applications/blockchains/teos { })
-    teos
-    ;
-
   vertcoind = vertcoin.override {
     withGui = false;
   };
