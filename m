From: "imsugeno" <g.tokyo.kazusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kotlin-lsp: add updateScript
Date: Sun, 15 Feb 2026 09:39:24 +0000
Message-ID: <490614.patch.a2d231af6148@nixpkgs.nixlore.dev>
In-Reply-To: <490614@nixpkgs.nixlore.dev>
References: <490614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490614/commits/a2d231af614851cb4534ba01d697c174f5f07570
X-GitHub-Login: imsugeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-lsp/package.nix |  2 ++
 pkgs/by-name/ko/kotlin-lsp/update.sh   | 27 ++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100755 pkgs/by-name/ko/kotlin-lsp/update.sh

diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
index bcf4ec962cf3..dd57a08d22ca 100644
--- a/pkgs/by-name/ko/kotlin-lsp/package.nix
+++ b/pkgs/by-name/ko/kotlin-lsp/package.nix
@@ -122,6 +122,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Official Kotlin Language Server from JetBrains (pre-alpha)";
     homepage = "https://github.com/Kotlin/kotlin-lsp";
diff --git a/pkgs/by-name/ko/kotlin-lsp/update.sh b/pkgs/by-name/ko/kotlin-lsp/update.sh
new file mode 100755
index 000000000000..2f9eb2144960
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-lsp/update.sh
@@ -0,0 +1,27 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
+
+set -eou pipefail
+
+latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL \
+  https://api.github.com/repos/Kotlin/kotlin-lsp/releases/latest \
+  | jq -r '.tag_name | ltrimstr("kotlin-lsp/v")')
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; kotlin-lsp.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+update-source-version kotlin-lsp "$latestVersion" || true
+
+for system in x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin; do
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 \
+      $(nix-prefetch-url --unpack $(nix-instantiate --eval -E \
+        "with import ./. {}; kotlin-lsp.src.url" --system "$system" | tr -d '"')))
+    update-source-version kotlin-lsp "$latestVersion" "$hash" \
+      --system="$system" --ignore-same-version
+done
