From: "Leonid Shevtsov" <leonid@shevtsov.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailtrap-local: init at 0.4.1
Date: Thu, 10 Sep 2026 11:57:48 +0000
Message-ID: <561895.patch.6e3613ab016b@nixpkgs.nixlore.dev>
In-Reply-To: <561895@nixpkgs.nixlore.dev>
References: <561895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561895/commits/6e3613ab016b2b6ccc251f99b60e304cad3f30fb
X-GitHub-Login: leonid-shevtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
Co-authored-by: Cursor <cursoragent@cursor.com>
---
 pkgs/by-name/ma/mailtrap-local/package.nix | 102 +++++++++++++++++++++
 pkgs/by-name/ma/mailtrap-local/source.nix  |   6 ++
 pkgs/by-name/ma/mailtrap-local/update.sh   |  77 ++++++++++++++++
 3 files changed, 185 insertions(+)
 create mode 100644 pkgs/by-name/ma/mailtrap-local/package.nix
 create mode 100644 pkgs/by-name/ma/mailtrap-local/source.nix
 create mode 100755 pkgs/by-name/ma/mailtrap-local/update.sh

diff --git a/pkgs/by-name/ma/mailtrap-local/package.nix b/pkgs/by-name/ma/mailtrap-local/package.nix
new file mode 100644
index 000000000000..fc8664518463
--- /dev/null
+++ b/pkgs/by-name/ma/mailtrap-local/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  buildGo126Module,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs_22,
+  npmHooks,
+  testers,
+}:
+
+let
+  source = import ./source.nix;
+
+  inherit (source)
+    version
+    vendorHash
+    ;
+
+  src = fetchFromGitHub {
+    owner = "mailtrap";
+    repo = "mailtrap-local";
+    tag = "v${version}";
+    hash = source.hash;
+  };
+
+  # Keep the UI separate because buildGoModule's go-modules derivation
+  # inherits attributes from the package derivation.
+  ui = stdenv.mkDerivation {
+    pname = "mailtrap-local-ui";
+    inherit src version;
+
+    sourceRoot = "${src.name}/frontend";
+
+    npmDeps = fetchNpmDeps {
+      inherit src;
+      sourceRoot = "${src.name}/frontend";
+      hash = source.npmDepsHash;
+    };
+
+    nativeBuildInputs = [
+      nodejs_22
+      npmHooks.npmConfigHook
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      npm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mv dist $out
+      runHook postInstall
+    '';
+  };
+in
+buildGo126Module (finalAttrs: {
+  pname = "mailtrap-local";
+  inherit src version vendorHash;
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  preBuild = ''
+    rm -rf cmd/mailtrap-local/dist
+    cp -r ${ui} cmd/mailtrap-local/dist
+    cp docs/api/openapi.yaml cmd/mailtrap-local/openapi.yaml
+  '';
+
+  postInstall = ''
+    ln -s mailtrap-local $out/bin/mailtrap-sendmail
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "mailtrap-local --version";
+    };
+    updateScript = {
+      supportedFeatures = [ "commit" ];
+      command = ./update.sh;
+    };
+    inherit ui;
+  };
+
+  meta = {
+    description = "Local email sandbox and catcher with SMTP, web UI, and JSON API";
+    homepage = "https://github.com/mailtrap/mailtrap-local";
+    changelog = "https://github.com/mailtrap/mailtrap-local/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ leonid-shevtsov ];
+    mainProgram = "mailtrap-local";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/ma/mailtrap-local/source.nix b/pkgs/by-name/ma/mailtrap-local/source.nix
new file mode 100644
index 000000000000..4dc879370c69
--- /dev/null
+++ b/pkgs/by-name/ma/mailtrap-local/source.nix
@@ -0,0 +1,6 @@
+{
+  version = "0.4.1";
+  hash = "sha256-t1WojIiqlP3u08tIh72uP7u+W47Vc7P5Tcq1u1naGFw=";
+  npmDepsHash = "sha256-g2A4IDLSXq7MnHyc84TGqo4zvzLVT1kyu4Bf4PmKPiQ=";
+  vendorHash = "sha256-75kQZfYj9bsYfH2sYt6GzI95LcP7tKAFxuFe1Qc/xCw=";
+}
diff --git a/pkgs/by-name/ma/mailtrap-local/update.sh b/pkgs/by-name/ma/mailtrap-local/update.sh
new file mode 100755
index 000000000000..13c4a1d102ce
--- /dev/null
+++ b/pkgs/by-name/ma/mailtrap-local/update.sh
@@ -0,0 +1,77 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git prefetch-npm-deps
+
+set -euo pipefail
+
+OWNER=mailtrap
+REPO=mailtrap-local
+
+curlArgs=(-L -s)
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curlArgs+=(-u ":${GITHUB_TOKEN}")
+fi
+TARGET_TAG="$(curl "${curlArgs[@]}" "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r '.tag_name')"
+TARGET_VERSION="${TARGET_TAG#v}"
+
+if [[ "$UPDATE_NIX_OLD_VERSION" == "$TARGET_VERSION" ]]; then
+  if [[ -n "$UPDATE_NIX_ATTR_PATH" ]]; then
+    echo "[{}]"
+  fi
+
+  exit 0
+fi
+
+extractVendorHash() {
+  local original="${1?original hash missing}"
+  local result
+  result="$(nix-build -A mailtrap-local.goModules 2>&1 | tail -n3 | grep 'got:' | cut -d: -f2- | xargs echo || true)"
+  [[ -z "$result" ]] && echo "$original" || echo "$result"
+}
+
+TMP="$(mktemp -d)"
+trap 'rm -rf "$TMP"' exit
+
+PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
+SOURCE_NIX="$PACKAGE_DIR/source.nix"
+
+PREFETCH_JSON="$TMP/prefetch.json"
+nix-prefetch-git --rev "$TARGET_TAG" --url "https://github.com/$OWNER/$REPO" > "$PREFETCH_JSON"
+PREFETCH_HASH="$(jq -r '.hash' < "$PREFETCH_JSON")"
+PREFETCH_PATH="$(jq -r '.path' < "$PREFETCH_JSON")"
+NPM_DEPS_HASH="$(prefetch-npm-deps "$PREFETCH_PATH/frontend/package-lock.json")"
+
+FAKE_HASH="sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+
+cat > "$SOURCE_NIX" <<EOF
+{
+  version = "$TARGET_VERSION";
+  hash = "$PREFETCH_HASH";
+  npmDepsHash = "$NPM_DEPS_HASH";
+  vendorHash = "$FAKE_HASH";
+}
+EOF
+
+GO_HASH="$(nix-instantiate --eval --raw -A mailtrap-local.vendorHash)"
+VENDOR_HASH="$(extractVendorHash "$GO_HASH")"
+
+cat > "$SOURCE_NIX" <<EOF
+{
+  version = "$TARGET_VERSION";
+  hash = "$PREFETCH_HASH";
+  npmDepsHash = "$NPM_DEPS_HASH";
+  vendorHash = "$VENDOR_HASH";
+}
+EOF
+
+if [[ -z "$UPDATE_NIX_ATTR_PATH" ]]; then
+  exit 0
+fi
+
+cat <<EOF
+[{
+  "attrPath": "$UPDATE_NIX_ATTR_PATH",
+  "oldVersion": "$UPDATE_NIX_OLD_VERSION",
+  "newVersion": "$TARGET_VERSION",
+  "files": ["$SOURCE_NIX"]
+}]
+EOF
