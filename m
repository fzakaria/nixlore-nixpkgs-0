From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] radicle-ci-broker: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:11 +0000
Message-ID: <564685.patch.00590ccb12f6@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/00590ccb12f6556618526c1bd0d5b9a9698f5738
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-ci-broker/package.nix |  3 ++-
 pkgs/by-name/ra/radicle-ci-broker/update.sh   | 18 ------------------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100755 pkgs/by-name/ra/radicle-ci-broker/update.sh

diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
index 04b53e7649e5..a48f7d0f7aa4 100644
--- a/pkgs/by-name/ra/radicle-ci-broker/package.nix
+++ b/pkgs/by-name/ra/radicle-ci-broker/package.nix
@@ -12,6 +12,7 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nixosTests,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -67,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     tests = { inherit (nixosTests) radicle-ci-broker; };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ra/radicle-ci-broker/update.sh b/pkgs/by-name/ra/radicle-ci-broker/update.sh
deleted file mode 100755
index 1438e6cd9a70..000000000000
--- a/pkgs/by-name/ra/radicle-ci-broker/update.sh
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnused gitMinimal nix-update
-
-set -euo pipefail
-
-dirname="$(dirname "${BASH_SOURCE[0]}")"
-
-url=$(nix-instantiate --eval --raw -A radicle-ci-broker.src.url)
-old_node=$(nix-instantiate --eval --raw -A radicle-ci-broker.src.node)
-
-ref=$(git ls-remote "$url" 'refs/namespaces/*/refs/tags/v*' \
-  | cut -f2 | grep -Ev '\^\{\}$' | sort -t/ -k6rV | head -1)
-[[ "$ref" =~ ^refs/namespaces/([^/]+)/refs/tags/v([^/]+)$ ]]
-new_node="${BASH_REMATCH[1]}"
-version="${BASH_REMATCH[2]}"
-
-sed -i "s/${old_node}/${new_node}/g" "${dirname}/package.nix"
-nix-update --version="$version" radicle-ci-broker
