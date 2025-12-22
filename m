From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bun-hook: make reproducable, rename Phases, update hashes for helix-gpt, cup-docker
Date: Mon, 22 Dec 2025 15:49:25 +0000
Message-ID: <473341.patch.b921a3d0decc@nixpkgs.nixlore.dev>
In-Reply-To: <473341@nixpkgs.nixlore.dev>
References: <473341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473341/commits/b921a3d0decc8054700938b68cc5c6134b0c3904
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Phase rename:
  - the install Phase is now in the build Phase
  - the fixup Phase is now in the Install Phase
- reproducability fixes:
  - all symlinks are rewritten to make them relative, this removes the random portions
  - the tar command only packs the contents of the tmp-dir, not the dir itself. This removes a random element from the path
- updated hashes for:
  - cup-docker
  - helix-gpt
---
 pkgs/by-name/bu/bun/hooks/bun-config-hook.sh | 10 ++++----
 pkgs/by-name/bu/bun/hooks/default.nix        | 25 ++++++++++++--------
 pkgs/by-name/cu/cup-docker/package.nix       |  2 +-
 pkgs/by-name/he/helix-gpt/package.nix        |  2 +-
 4 files changed, 21 insertions(+), 18 deletions(-)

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
index 608aad78655f..33d04e92f7dc 100644
--- a/pkgs/by-name/bu/bun/hooks/default.nix
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -6,6 +6,7 @@
   cacert,
   makeSetupHook,
   bun,
+  symlinks,
 }:
 
 {
@@ -41,12 +42,13 @@
             jq
             moreutils
             bun
+            symlinks
           ]
           ++ args'.nativeBuildInputs or [ ];
 
-          installPhase =
-            args.installPhase or ''
-              runHook preInstall
+          buildPhase =
+            args.buildPhase or ''
+              runHook preBuild
 
               export HOME=$(mktemp -d)
               export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
@@ -59,25 +61,28 @@
                   ${lib.escapeShellArgs installFlags} \
                   --frozen-lockfile
 
-              runHook postInstall
+              # rewrite all symlinks to be relative
+              symlinks -cr $BUN_INSTALL_CACHE_DIR
+
+              runHook postBuild
             '';
 
           # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
-          fixupPhase =
-            args.fixupPhase or ''
-              runHook preFixup
+          installPhase =
+            args.installPhase or ''
+              runHook preInstall
 
               tar --sort=name \
                 --mtime="@$SOURCE_DATE_EPOCH" \
                 --owner=0 --group=0 --numeric-owner \
                 --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
-                -czf $out $BUN_INSTALL_CACHE_DIR
+                -czf $out -C $BUN_INSTALL_CACHE_DIR .
 
-                runHook postFixup
+                runHook postInstall
             '';
 
           dontConfigure = args'.dontConfigure or true;
-          dontBuild = args'.dontBuild or true;
+          dontFixup = args'.dontFixup or true;
 
           inherit outputHash outputHashAlgo;
           outputHashMode = "recursive";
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
index 1eb82bb2271d..112b667547a8 100644
--- a/pkgs/by-name/he/helix-gpt/package.nix
+++ b/pkgs/by-name/he/helix-gpt/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   bunDeps = bun.fetchDeps {
     inherit src version pname;
-    hash = "sha256-h/fEGJNdh3HlFOIg6wVekBFJY+JSv+lMAKA1oB7HV54=";
+    hash = "sha256-rnbQDZdql418bDJZ3le4KGedtywE2M1ZIv0ZFnLObZU=";
   };
 
   dontBuild = true;
