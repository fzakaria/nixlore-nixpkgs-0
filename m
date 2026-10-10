From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: fix update script
Date: Sat, 10 Oct 2026 05:08:05 +0000
Message-ID: <572352.patch.1de9f03435da@nixpkgs.nixlore.dev>
In-Reply-To: <572352@nixpkgs.nixlore.dev>
References: <572352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572352/commits/1de9f03435da9a8e2175d35c569c84c86fc72099
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 12 +++++-------
 pkgs/by-name/fe/fermyon-spin/update.sh   | 24 ++++++++++++++++++++++++
 2 files changed, 29 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/fe/fermyon-spin/update.sh

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index a3a14abe4e4e..1994ee0b541d 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -9,8 +9,6 @@
   stdenv,
   installShellFiles,
   testers,
-  nix-update-script,
-  fermyon-spin,
   buildPackages,
 }:
 
@@ -42,11 +40,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Spin's build.rs attempts to run rustup to compile wasm test fixtures unless disabled
     BUILD_SPIN_EXAMPLES = "0";
 
-    # for new releases:
+    # The update bot handles this automatically. For doing it manually:
     # curl -s https://api.github.com/repos/spinframework/spin/commits/v${finalAttrs.version} | jq '{ sha: .sha[0:8], date: .commit.committer.date[0:10], ts: .commit.committer.date }'
-    VERGEN_GIT_SHA = "c0b3726a";
-    VERGEN_GIT_COMMIT_DATE = "2026-08-25";
-    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-08-25T21:29:56Z";
+    VERGEN_GIT_SHA = "7ca44bed";
+    VERGEN_GIT_COMMIT_DATE = "2026-10-05";
+    VERGEN_GIT_COMMIT_TIMESTAMP = "2026-10-05T23:27:44Z";
     VERGEN_GIT_BRANCH = "main";
   }
   // lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.buildPlatform.isLinux) {
@@ -75,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         package = finalAttrs.finalPackage;
       };
     };
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/fe/fermyon-spin/update.sh b/pkgs/by-name/fe/fermyon-spin/update.sh
new file mode 100755
index 000000000000..997ceac40577
--- /dev/null
+++ b/pkgs/by-name/fe/fermyon-spin/update.sh
@@ -0,0 +1,24 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused nix-update
+
+set -euo pipefail
+
+PACKAGE_DIR="pkgs/by-name/fe/fermyon-spin"
+PACKAGE_FILE="$PACKAGE_DIR/package.nix"
+
+# 1. Fetch latest release tag and commit metadata from GitHub
+LATEST_TAG=$(curl -s "https://api.github.com/repos/spinframework/spin/releases/latest" | jq -r .tag_name)
+LATEST_VERSION="${LATEST_TAG#v}"
+
+COMMIT_DATA=$(curl -s "https://api.github.com/repos/spinframework/spin/commits/$LATEST_TAG")
+GIT_SHA=$(echo "$COMMIT_DATA" | jq -r '.sha[0:8]')
+GIT_DATE=$(echo "$COMMIT_DATA" | jq -r '.commit.committer.date[0:10]')
+GIT_TIMESTAMP=$(echo "$COMMIT_DATA" | jq -r '.commit.committer.date')
+
+# 2. Run nix-update to bump version, src hash, and cargoHash
+nix-update --version "$LATEST_VERSION" fermyon-spin
+
+# 3. Update the VERGEN environment variables in package.nix
+sed -i -E "s/VERGEN_GIT_SHA = \"[^\"]+\";/VERGEN_GIT_SHA = \"$GIT_SHA\";/" "$PACKAGE_FILE"
+sed -i -E "s/VERGEN_GIT_COMMIT_DATE = \"[^\"]+\";/VERGEN_GIT_COMMIT_DATE = \"$GIT_DATE\";/" "$PACKAGE_FILE"
+sed -i -E "s/VERGEN_GIT_COMMIT_TIMESTAMP = \"[^\"]+\";/VERGEN_GIT_COMMIT_TIMESTAMP = \"$GIT_TIMESTAMP\";/" "$PACKAGE_FILE"
