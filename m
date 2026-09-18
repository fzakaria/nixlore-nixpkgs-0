From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] radicle-native-ci: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:10 +0000
Message-ID: <564685.patch.c5c2ca7d0c5d@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/c5c2ca7d0c5df3c023411b261fda17c985614548
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-native-ci/package.nix |  3 ++-
 pkgs/by-name/ra/radicle-native-ci/update.sh   | 18 ------------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100755 pkgs/by-name/ra/radicle-native-ci/update.sh

diff --git a/pkgs/by-name/ra/radicle-native-ci/package.nix b/pkgs/by-name/ra/radicle-native-ci/package.nix
index 83554cf81144..1a29788470f7 100644
--- a/pkgs/by-name/ra/radicle-native-ci/package.nix
+++ b/pkgs/by-name/ra/radicle-native-ci/package.nix
@@ -8,6 +8,7 @@
   gitMinimal,
   writableTmpDirAsHomeHook,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -42,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Radicle CI adapter for native CI";
diff --git a/pkgs/by-name/ra/radicle-native-ci/update.sh b/pkgs/by-name/ra/radicle-native-ci/update.sh
deleted file mode 100755
index 2f31852ae34b..000000000000
--- a/pkgs/by-name/ra/radicle-native-ci/update.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnused gitMinimal nix-update
-
-set -euo pipefail
-
-dirname="$(dirname "${BASH_SOURCE[0]}")"
-
-url=$(nix-instantiate --eval --raw -A radicle-native-ci.src.url)
-old_node=$(nix-instantiate --eval --raw -A radicle-native-ci.src.node)
-
-ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/v*' \
-  | cut -f2 | grep -Ev '\^\{\}$' | sort -t/ -k6rV | head -1)
-[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/v([^/]+)$ ]]
-new_node="${BASH_REMATCH[1]}"
-version="${BASH_REMATCH[2]}"
-
-sed -i "s/${old_node}/${new_node}/g" "${dirname}/package.nix"
-nix-update --version="$version" radicle-native-ci
