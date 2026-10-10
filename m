From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opensearch-dashboards: init at 3.8.0
Date: Sat, 10 Oct 2026 18:14:48 +0000
Message-ID: <572568.patch.4e84548aec6c@nixpkgs.nixlore.dev>
In-Reply-To: <572568@nixpkgs.nixlore.dev>
References: <572568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572568/commits/4e84548aec6ca6c3eba9d0fc4e7d8b9fe5143bea
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dom Rodriguez <shymega@shymega.org.uk>
(cherry picked from commit 559e22bb5936e9d3f4fb86efecd2f085b3801fc9)
---
 .../op/opensearch-dashboards/package.nix      | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/op/opensearch-dashboards/package.nix

diff --git a/pkgs/by-name/op/opensearch-dashboards/package.nix b/pkgs/by-name/op/opensearch-dashboards/package.nix
new file mode 100644
index 000000000000..f26797ee37a0
--- /dev/null
+++ b/pkgs/by-name/op/opensearch-dashboards/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  # nativeBuildInputs
+  makeWrapper,
+
+  # Runtime deps
+  nodejs,
+  coreutils,
+  which,
+
+  # updateScript
+  writeShellScript,
+  curl,
+  common-updater-scripts,
+  jq,
+
+  # Optional override for disabling security aspects
+  disableSecurity ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opensearch-dashboards";
+  version = "3.8.0";
+
+  src =
+    finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/libexec/opensearch-dashboards $out/bin
+    mv * $out/libexec/opensearch-dashboards/
+    rm -r $out/libexec/opensearch-dashboards/node
+    makeWrapper $out/libexec/opensearch-dashboards/bin/opensearch-dashboards $out/bin/opensearch-dashboards \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          nodejs
+          coreutils
+          which
+        ]
+      }"
+    sed -i 's@NODE=.*@NODE=${nodejs}/bin/node@' $out/libexec/opensearch-dashboards/bin/opensearch-dashboards
+
+    ${lib.optionalString disableSecurity "rm -r $out/libexec/opensearch-dashboards/plugins/securityDashboards"}
+  '';
+
+  passthru = {
+    sources = {
+      "aarch64-linux" = fetchurl {
+        url = "https://artifacts.opensearch.org/releases/bundle/opensearch-dashboards/${finalAttrs.version}/opensearch-dashboards-${finalAttrs.version}-linux-arm64.tar.gz";
+        hash = "sha256-J6n9u0LmjxCHGELZWnRreHmpre0YYKNsIu+yWOpLmFs=";
+      };
+      "x86_64-linux" = fetchurl {
+        url = "https://artifacts.opensearch.org/releases/bundle/opensearch-dashboards/${finalAttrs.version}/opensearch-dashboards-${finalAttrs.version}-linux-x64.tar.gz";
+        hash = "sha256-cN9Zd4e1qLt4o7by8i4Xv5VoNTzQ7uh6OPND+s/kqyw=";
+      };
+    };
+    updateScript = writeShellScript "update-opensearch-dashboards" ''
+      set -o errexit
+      export PATH="${
+        lib.makeBinPath [
+          curl
+          jq
+          common-updater-scripts
+        ]
+      }"
+      NEW_VERSION="$(curl -s "https://api.github.com/repos/opensearch-project/opensearch-dashboards/tags" | jq -r '.[0].name')"
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
+          echo "No update available."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
+        update-source-version "opensearch-dashboards" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://github.com/opensearch-project/OpenSearch-Dashboards/blob/${finalAttrs.version}/release-notes/opensearch-dashboards.release-notes-${finalAttrs.version}.md";
+    description = "Visualize logs and time-stamped data";
+    downloadPage = "https://github.com/opensearch-project/OpenSearch-Dashboards";
+    homepage = "https://opensearch.org/docs/latest/dashboards/index/";
+    license = lib.licenses.asl20;
+    mainProgram = "opensearch-dashboards";
+    maintainers = with lib.maintainers; [
+      makefu
+      shymega
+    ];
+    platforms = lib.attrNames finalAttrs.passthru.sources;
+  };
+})
