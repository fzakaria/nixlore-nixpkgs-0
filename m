From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caelestia-shell: add updateScript, caelestia-cli: cleanup
Date: Wed, 26 Aug 2026 03:11:39 +0000
Message-ID: <556608.patch.63ba5e4c40dd@nixpkgs.nixlore.dev>
In-Reply-To: <556608@nixpkgs.nixlore.dev>
References: <556608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556608/commits/63ba5e4c40dd6f9a504b4f3552c6ba7120bed344
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.7 Flash)
---
 pkgs/by-name/ca/caelestia-cli/package.nix   |  3 +-
 pkgs/by-name/ca/caelestia-shell/package.nix |  1 +
 pkgs/by-name/ca/caelestia-shell/update.sh   | 42 +++++++++++++++++++++
 3 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ca/caelestia-shell/update.sh

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
index ee8c68158b89..039b73e2dd5e 100644
--- a/pkgs/by-name/ca/caelestia-cli/package.nix
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -74,7 +74,6 @@ python3.pkgs.buildPythonApplication rec {
         --replace-fail '"qs", "-c", "caelestia"' '"caelestia-shell"'
 
     substituteInPlace src/caelestia/subcommands/toggle.py \
-        --replace-fail 'discord' 'discord' \
         --replace-fail '["todoist"]' '["todoist.desktop"]'
   '';
 
@@ -83,7 +82,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   meta = {
-    description = "The main control script for the Caelestia dotfiles";
+    description = "The main control script for the Caelestia Shell";
     homepage = "https://github.com/caelestia-dots/cli";
     license = lib.licenses.gpl3Only;
     mainProgram = "caelestia";
diff --git a/pkgs/by-name/ca/caelestia-shell/package.nix b/pkgs/by-name/ca/caelestia-shell/package.nix
index 36c90297b327..bfb792d41e6d 100644
--- a/pkgs/by-name/ca/caelestia-shell/package.nix
+++ b/pkgs/by-name/ca/caelestia-shell/package.nix
@@ -202,6 +202,7 @@ stdenv.mkDerivation {
 
   passthru = {
     inherit plugin extras m3shapesModule;
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/ca/caelestia-shell/update.sh b/pkgs/by-name/ca/caelestia-shell/update.sh
new file mode 100755
index 000000000000..beeabed20679
--- /dev/null
+++ b/pkgs/by-name/ca/caelestia-shell/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq python3 nix
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+PKG_NIX="$ROOT/package.nix"
+
+TAG="$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/caelestia-dots/shell/releases/latest | jq -r .tag_name)"
+VERSION="${TAG#v}"
+
+REV="$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/caelestia-dots/shell/commits/$TAG" | jq -r .sha)"
+
+TAR_URL="https://github.com/caelestia-dots/shell/releases/download/v${VERSION}/caelestia-shell-v${VERSION}.tar.gz"
+SHELL_RAW="$(nix-prefetch-url "$TAR_URL" 2>/dev/null | tail -n 1)"
+SHELL_SRI="$(nix hash convert --to sri --hash-algo sha256 "$SHELL_RAW")"
+
+CMAKE_TXT="$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://raw.githubusercontent.com/caelestia-dots/shell/$REV/CMakeLists.txt")"
+M3_REV="$(echo "$CMAKE_TXT" | grep "set(M3SHAPES_REV" | awk '{print $2}' | tr -d ')')"
+M3_RAW="$(nix-prefetch-url --unpack "https://github.com/soramanew/m3shapes/archive/$M3_REV.tar.gz" 2>/dev/null | tail -n 1)"
+M3_SRI="$(nix hash convert --to sri --hash-algo sha256 "$M3_RAW")"
+
+python3 - << PY
+import re
+
+with open("$PKG_NIX", "r") as f:
+    content = f.read()
+
+content = re.sub(r'version\s*=\s*"[^"]+";', f'version = "$VERSION";', content, count=1)
+content = re.sub(r'rev\s*=\s*"[^"]+";', f'rev = "$REV";', content, count=1)
+
+m3_pattern = r'(m3shapes_src\s*=\s*fetchFromGitHub\s*\{[^}]*?rev\s*=\s*")[^"]+(";\s*hash\s*=\s*")[^"]+(";\s*\};)'
+content = re.sub(m3_pattern, rf'\g<1>$M3_REV\g<2>$M3_SRI\g<3>', content, flags=re.DOTALL)
+
+shell_pattern = r'(shellSrc\s*=\s*fetchurl\s*\{[^}]*?hash\s*=\s*")[^"]+(";\s*\};)'
+content = re.sub(shell_pattern, rf'\g<1>$SHELL_SRI\g<2>', content, flags=re.DOTALL)
+
+with open("$PKG_NIX", "w") as f:
+    f.write(content)
+PY
+
+echo "Successfully updated caelestia-shell to $VERSION ($REV)"
