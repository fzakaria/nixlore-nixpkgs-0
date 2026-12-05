From: "teesh3rt" <ilaylevy611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] u2c: init at 2.25-unstable-2026-10-05
Date: Sat, 05 Dec 2026 10:23:22 +0000
Message-ID: <597874.patch.8cd25d2ffb52@nixpkgs.nixlore.dev>
In-Reply-To: <597874@nixpkgs.nixlore.dev>
References: <597874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597874/commits/8cd25d2ffb52cc470f5a47932dec5fd855970713
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5a5eb9884802cba177a0e949ea8e10cd403dd74)
---
 pkgs/by-name/u2/u2c/package.nix | 66 +++++++++++++++++++++++++++++++++
 pkgs/by-name/u2/u2c/update.sh   | 39 +++++++++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/u2/u2c/package.nix
 create mode 100644 pkgs/by-name/u2/u2c/update.sh

diff --git a/pkgs/by-name/u2/u2c/package.nix b/pkgs/by-name/u2/u2c/package.nix
new file mode 100644
index 000000000000..f2e75e23dbbd
--- /dev/null
+++ b/pkgs/by-name/u2/u2c/package.nix
@@ -0,0 +1,66 @@
+{
+  fetchFromGitHub,
+  stdenvNoCC,
+  python3,
+  writeShellApplication,
+  lib,
+  curl,
+  jq,
+  nix,
+  common-updater-scripts,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "u2c";
+  version = "2.25-unstable-2026-10-05";
+
+  # this does not use `copyparty.src` due to u2c being largely
+  # detached from the project itself and having its own versioning.
+  # this is also why we have a custom update script (see below).
+  src = fetchFromGitHub {
+    owner = "9001";
+    repo = "copyparty";
+    rev = "64f574fe94d5138544b34bb899324a7aa8405e2c";
+    hash = "sha256-X0+ZpUlZg9PKnbG6anpDkux3cJwJ6vKNwp58W2I1ysw=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 $src/bin/u2c.py $out/bin/u2c
+    runHook postInstall
+  '';
+
+  buildInputs = [
+    python3
+  ];
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "update-u2c";
+
+    runtimeInputs = [
+      curl
+      jq
+      nix
+      common-updater-scripts
+    ];
+
+    text = builtins.readFile ./update.sh;
+  });
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "Upload to copyparty";
+    homepage = "https://github.com/9001/copyparty";
+    mainProgram = "u2c";
+    license = licenses.mit;
+    maintainers = [
+      maintainers.teesh3rt
+      maintainers.shelvacu
+    ];
+    priority = 3;
+  };
+})
diff --git a/pkgs/by-name/u2/u2c/update.sh b/pkgs/by-name/u2/u2c/update.sh
new file mode 100644
index 000000000000..2b31e60939f2
--- /dev/null
+++ b/pkgs/by-name/u2/u2c/update.sh
@@ -0,0 +1,39 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+attr="$UPDATE_NIX_ATTR_PATH"
+
+curl_args=(-fsSL)
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curl_args+=(-H "Authorization: Bearer $GITHUB_TOKEN")
+fi
+
+commit="$(
+  curl "${curl_args[@]}" \
+    "https://api.github.com/repos/9001/copyparty/commits?sha=hovudstraum&path=bin/u2c.py&per_page=1" |
+    jq -r '.[0] | .sha + " " + .commit.committer.date[:10]'
+)"
+read -r rev date <<<"$commit"
+
+old_rev="$(nix-instantiate --eval -A "$attr.src.rev" | tr -d '"')"
+if [[ "$rev" == "$old_rev" ]]; then
+  echo "u2c.py unchanged since $rev" >&2
+  echo "[]"
+  exit 0
+fi
+
+s_version="$(
+  curl "${curl_args[@]}" "https://raw.githubusercontent.com/9001/copyparty/$rev/bin/u2c.py" |
+    sed -nE 's/^S_VERSION = "([^"]+)"$/\1/p' |
+    head -n1
+)"
+
+if [[ -z "$s_version" ]]; then
+  echo "Could not extract S_VERSION from u2c.py at $rev" >&2
+  exit 1
+fi
+
+update-source-version "$attr" "$s_version-unstable-$date" \
+  --rev="$rev" \
+  --ignore-same-version \
+  --print-changes
