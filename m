From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] dokieli: Replace nix-update-script with custom solution
Date: Sat, 20 Sep 2025 19:27:17 +0000
Message-ID: <444745.patch.37d800d428ee@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/37d800d428ee17c112c097680b3208e98db62869
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update choked on trying to update offlineCache.hash, because it doesn't update missing-hashes.json.
---
 pkgs/by-name/do/dokieli/package.nix   | 21 +++++++++++++++++---
 pkgs/by-name/do/dokieli/updateDeps.sh | 28 +++++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/do/dokieli/updateDeps.sh

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 20f9cae11f7d..4b0267558af3 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
   fetchFromGitHub,
+  unstableGitUpdater,
   makeWrapper,
-  nix-update-script,
+  writeShellApplication,
+  _experimental-update-script-combinators,
+  nix,
   serve,
   stdenv,
   xsel,
@@ -48,8 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
       --chdir $out
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
+  passthru = {
+    updateScriptSrc = unstableGitUpdater { };
+    updateScriptDeps = writeShellApplication {
+      name = "update-dokieli-berry-deps";
+      runtimeInputs = [
+        nix
+        yarn-berry.yarn-berry-fetcher
+      ];
+      text = lib.strings.readFile ./updateDeps.sh;
+    };
+    updateScript = _experimental-update-script-combinators.sequence [
+      finalAttrs.passthru.updateScriptSrc
+      (lib.getExe finalAttrs.passthru.updateScriptDeps)
+    ];
   };
 
   meta = {
diff --git a/pkgs/by-name/do/dokieli/updateDeps.sh b/pkgs/by-name/do/dokieli/updateDeps.sh
new file mode 100644
index 000000000000..a62459a058ff
--- /dev/null
+++ b/pkgs/by-name/do/dokieli/updateDeps.sh
@@ -0,0 +1,28 @@
+#!usr/bin/env bash
+
+export UPDATE_NIX_ATTR_PATH="${UPDATE_NIX_ATTR_PATH:-dokieli}"
+
+oldversion="${UPDATE_NIX_OLD_VERSION-}"
+newversion="$(nix-instantiate . --eval --strict -A "$UPDATE_NIX_ATTR_PATH.version" | cut -d'"' -f2)"
+
+if [ "$oldversion" == "$newversion" ]; then
+  echo "No new version."
+  exit 0
+fi
+
+workdir="$(mktemp -d)"
+
+# File to replace stuff in
+fname="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" $UPDATE_NIX_ATTR_PATH).file" | cut -d'"' -f2)"
+
+oldhash="$(nix-instantiate . --eval --strict -A "$UPDATE_NIX_ATTR_PATH.offlineCache.outputHash" | cut -d'"' -f2)"
+
+newsource="$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)"
+
+yarn-berry-fetcher missing-hashes "$newsource"/yarn.lock > "$workdir"/missing-hashes.json
+newhash="$(yarn-berry-fetcher prefetch "$newsource"/yarn.lock "$workdir"/missing-hashes.json)"
+
+sed -i "$fname" \
+  -e "s|$oldhash|$newhash|g"
+
+mv "$workdir"/missing-hashes.json "$(dirname "$fname")"/missing-hashes.json
