From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bun.fetchDeps: remove randomness from mktemp, rewrite symlinks, update hashes for helix-gpt, cup-docker
Date: Mon, 29 Dec 2025 05:08:19 +0000
Message-ID: <474966.patch.e745748ab276@nixpkgs.nixlore.dev>
In-Reply-To: <474966@nixpkgs.nixlore.dev>
References: <474966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474966/commits/e745748ab276c0edd81c8f48bfb9e88cd13ae2d9
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- reproducability fixes:
  - all symlinks are rewritten to make them relative, this removes the random portions
  - the tar command only packs the contents of the tmp-dir, not the dir itself. This removes a random element from the path
- updated hashes for:
  - cup-docker
  - helix-gpt
---
 pkgs/by-name/bu/bun/hooks/bun-config-hook.sh | 10 ++++------
 pkgs/by-name/bu/bun/hooks/default.nix        |  6 +++++-
 pkgs/by-name/cu/cup-docker/package.nix       |  2 +-
 pkgs/by-name/he/helix-gpt/package.nix        |  2 +-
 4 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
index 21320fe65b80..435a042e99a7 100644
--- a/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
+++ b/pkgs/by-name/bu/bun/hooks/bun-config-hook.sh
@@ -13,18 +13,16 @@ bunConfigHook() {
       exit 1
     fi
 
-    # `bunDeps` should be a tarball
-    unpackFile "$bunDeps"
-    bunDepsCopy="$(stripHash "./nix" | xargs realpath)"
-
     echo "Configuring bun store"
 
     HOME=$(mktemp -d)
     BUN_INSTALL_CACHE_DIR=$(mktemp -d)
     export HOME BUN_INSTALL_CACHE_DIR
 
-    cp -Tr "$bunDepsCopy" "$BUN_INSTALL_CACHE_DIR"
-    chmod -R +w "$BUN_INSTALL_CACHE_DIR"
+    pushd "$BUN_INSTALL_CACHE_DIR"
+    # `bunDeps` should be a tarball
+    unpackFile "$bunDeps"
+    popd
 
     echo "Installing dependencies"
     if [[ -n "$bunWorkspaces" ]]; then
diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
index 608aad78655f..b0473b6c288a 100644
--- a/pkgs/by-name/bu/bun/hooks/default.nix
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -6,6 +6,7 @@
   cacert,
   makeSetupHook,
   bun,
+  symlinks,
 }:
 
 {
@@ -41,6 +42,7 @@
             jq
             moreutils
             bun
+            symlinks
           ]
           ++ args'.nativeBuildInputs or [ ];
 
@@ -60,6 +62,8 @@
                   --frozen-lockfile
 
               runHook postInstall
+              # rewrite all symlinks to be relative
+              symlinks -cr $BUN_INSTALL_CACHE_DIR
             '';
 
           # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
@@ -71,7 +75,7 @@
                 --mtime="@$SOURCE_DATE_EPOCH" \
                 --owner=0 --group=0 --numeric-owner \
                 --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
-                -czf $out $BUN_INSTALL_CACHE_DIR
+                -czf $out -C $BUN_INSTALL_CACHE_DIR .
 
                 runHook postFixup
             '';
diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
index 0fd448e77c31..d15b0160b44a 100644
--- a/pkgs/by-name/cu/cup-docker/package.nix
+++ b/pkgs/by-name/cu/cup-docker/package.nix
@@ -27,7 +27,7 @@ let
         src
         sourceRoot
         ;
-      hash = "sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=";
+      hash = "sha256-wxkF4JCN6+5dyMTPkH3b/TQbdguiCIyx7OBIRE+k0YE=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/web";
diff --git a/pkgs/by-name/he/helix-gpt/package.nix b/pkgs/by-name/he/helix-gpt/package.nix
index fc67baf4b89c..d3a8fd8f5eb2 100644
--- a/pkgs/by-name/he/helix-gpt/package.nix
+++ b/pkgs/by-name/he/helix-gpt/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   bunDeps = bun.fetchDeps {
     inherit src version pname;
-    hash = "sha256-h/fEGJNdh3HlFOIg6wVekBFJY+JSv+lMAKA1oB7HV54=";
+    hash = "sha256-rnbQDZdql418bDJZ3le4KGedtywE2M1ZIv0ZFnLObZU=";
   };
 
   dontBuild = true;
