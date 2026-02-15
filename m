From: "imsugeno" <g.tokyo.kazusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.jetbrains.kotlin: add updateScript
Date: Sun, 15 Feb 2026 09:33:23 +0000
Message-ID: <490612.patch.5f5a7becd4c4@nixpkgs.nixlore.dev>
In-Reply-To: <490612@nixpkgs.nixlore.dev>
References: <490612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490612/commits/5f5a7becd4c4d13c7662205c9b82a69deb34bdc8
X-GitHub-Login: imsugeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/jetbrains.kotlin/default.nix   |  2 ++
 .../extensions/jetbrains.kotlin/update.sh     | 29 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100755 pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/update.sh

diff --git a/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix b/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix
index 077d0a623f23..73d47a7c41a5 100644
--- a/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/default.nix
@@ -62,6 +62,8 @@ vscode-utils.buildVscodeExtension {
     rm -rf server/jre
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Official Kotlin Language Server extension for VSCode from JetBrains";
     homepage = "https://github.com/Kotlin/kotlin-lsp";
diff --git a/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/update.sh b/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/update.sh
new file mode 100755
index 000000000000..b1e8590e9949
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/jetbrains.kotlin/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
+
+set -eou pipefail
+
+latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL \
+  https://api.github.com/repos/Kotlin/kotlin-lsp/releases/latest \
+  | jq -r '.tag_name | ltrimstr("kotlin-lsp/v")')
+currentVersion=$(nix-instantiate --eval -E \
+  "with import ./. {}; vscode-extensions.jetbrains.kotlin.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+update-source-version vscode-extensions.jetbrains.kotlin "$latestVersion" || true
+
+for system in x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin; do
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 \
+      $(nix-prefetch-url $(nix-instantiate --eval -E \
+        "with import ./. {}; vscode-extensions.jetbrains.kotlin.src.url" \
+        --system "$system" | tr -d '"')))
+    update-source-version vscode-extensions.jetbrains.kotlin "$latestVersion" "$hash" \
+      --system="$system" --ignore-same-version
+done
