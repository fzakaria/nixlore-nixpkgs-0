From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphene-hardened-malloc: 2025092700 -> 14
Date: Sun, 26 Jul 2026 14:01:48 +0000
Message-ID: <545956.patch.88601147d7d5@nixpkgs.nixlore.dev>
In-Reply-To: <545956@nixpkgs.nixlore.dev>
References: <545956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545956/commits/88601147d7d5a0f1e556b481f89c07e9ed016577
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fce89da5259517e9f519aab3be7fdd9084e68e0)
---
 .../gr/graphene-hardened-malloc/package.nix        | 14 +++++++++-----
 pkgs/by-name/gr/graphene-hardened-malloc/update.sh | 10 ----------
 2 files changed, 9 insertions(+), 15 deletions(-)
 delete mode 100755 pkgs/by-name/gr/graphene-hardened-malloc/update.sh

diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/package.nix b/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
index bffb4d7959a1..be0fece666ec 100644
--- a/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
+++ b/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   makeWrapper,
+  nix-update-script,
   python3,
   runCommand,
   stdenv,
@@ -10,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "graphene-hardened-malloc";
-  version = "2025092700";
+  version = "14";
 
   src = fetchFromGitHub {
     owner = "GrapheneOS";
     repo = "hardened_malloc";
-    rev = finalAttrs.version;
-    hash = "sha256-t7PnBwpGh53+ZqTbnm8lYaNBtUgLev9kbvFlbfSCBrU=";
+    tag = finalAttrs.version;
+    hash = "sha256-QUGDJyTnD5MuBUMlc4PZOZSAfevVUB6QbncVyXIAgb8=";
   };
 
   nativeCheckInputs = [ python3 ];
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   separateDebugInfo = true;
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
     ld-preload-tests = stdenv.mkDerivation {
       name = "${finalAttrs.pname}-ld-preload-tests";
       inherit (finalAttrs) src;
@@ -104,7 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
       corruption vulnerabilities yet aims to provide decent overall performance.
     '';
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ris ];
+    maintainers = with lib.maintainers; [
+      ris
+      baksa
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/update.sh b/pkgs/by-name/gr/graphene-hardened-malloc/update.sh
deleted file mode 100755
index 67ca22cacb82..000000000000
--- a/pkgs/by-name/gr/graphene-hardened-malloc/update.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash cacert curl common-updater-scripts
-# shellcheck shell=bash
-set -eu -o pipefail
-
-host="https://releases.grapheneos.org"
-read -ra metadata <<< "$(curl -s "$host/caiman-stable")"
-version=${metadata[0]}
-
-update-source-version graphene-hardened-malloc "$version"
