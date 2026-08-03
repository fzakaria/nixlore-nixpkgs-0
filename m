From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] command-code: feat passthru.updateScript
Date: Mon, 03 Aug 2026 11:24:45 +0000
Message-ID: <548781.patch.9d01b1e795af@nixpkgs.nixlore.dev>
In-Reply-To: <548781@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781/commits/9d01b1e795afa200a0b9b70e8307d9ecd7bd3f1f
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/command-code/package.nix |  8 +++++---
 pkgs/by-name/co/command-code/update.sh   | 25 ++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/co/command-code/update.sh

diff --git a/pkgs/by-name/co/command-code/package.nix b/pkgs/by-name/co/command-code/package.nix
index 30e97f914ed4..bf51a81e7a7a 100644
--- a/pkgs/by-name/co/command-code/package.nix
+++ b/pkgs/by-name/co/command-code/package.nix
@@ -5,13 +5,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "command-code";
-  version = "1.9.0";
+  version = "1.15.0";
 
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://registry.npmjs.org/command-code/-/command-code-${finalAttrs.version}.tgz";
-    hash = "sha256-cqi8dvR0+WX3YQqvsXGpTy6KlwFwrKy5WfGO9EUynNc=";
+    hash = "sha256-WIFmU7glEE5IJlI/a0G+WDjTdfbh3VD3h298Tf9eB2w=";
   };
 
   # required until https://github.com/CommandCodeAI/command-code/issues/621 is fixed
@@ -20,10 +20,12 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-W8e5NsBea4gIAkHJCH68TIJyaamEp+aCnVRmUGXwNdI=";
+  npmDepsHash = "sha256-9fXgFM4nEfFv5nBpUxfWO7jJsVkJ5aaiA9YGaReNTzI=";
 
   dontNpmBuild = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Coding agent that continuously learns your coding taste";
     homepage = "https://commandcode.ai/";
diff --git a/pkgs/by-name/co/command-code/update.sh b/pkgs/by-name/co/command-code/update.sh
new file mode 100755
index 000000000000..810900791e2b
--- /dev/null
+++ b/pkgs/by-name/co/command-code/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nodejs jq nix-update
+
+set -euo pipefail
+
+package_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
+temporary_dir="$(mktemp -d)"
+trap 'rm -rf "$temporary_dir"' EXIT
+
+version="$(npm view command-code version)"
+npm pack --ignore-scripts --pack-destination "$temporary_dir" "command-code@$version" >/dev/null
+tar -xzf "$temporary_dir/command-code-$version.tgz" -C "$temporary_dir"
+jq 'del(.devDependencies)' "$temporary_dir/package/package.json" > "$temporary_dir/package.json"
+cp "$temporary_dir/package.json" "$package_dir/package.json"
+
+cd "$package_dir"
+npm install \
+  --package-lock-only \
+  --ignore-scripts \
+  --omit=dev \
+  --no-audit \
+  --no-fund
+
+cd "$(git -C "$package_dir" rev-parse --show-toplevel)"
+NIXPKGS_ALLOW_UNFREE=1 nix-update command-code --version "$version" --build
