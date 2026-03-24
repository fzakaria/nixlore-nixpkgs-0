From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpmConfigHook: disable version management before any execution of pnpm commands
Date: Tue, 24 Mar 2026 18:44:22 +0000
Message-ID: <503118.patch.4f0a7d184a07@nixpkgs.nixlore.dev>
In-Reply-To: <503118@nixpkgs.nixlore.dev>
References: <503118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503118/commits/4f0a7d184a072d3c828e0d25bb7efea66d08a036
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would prevent hanging when pnpm tries to download the version set in package.json.
---
 .../node/fetch-pnpm-deps/pnpm-config-hook.sh        | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
index e481f627c66e..2590de95343a 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
@@ -17,6 +17,12 @@ pnpmConfigHook() {
       exit 1
     fi
 
+    # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
+    # any pnpm command would fail in that directory, the following disables this
+    pushd $HOME
+    pnpm config set manage-package-manager-versions false
+    popd
+
     echo "Found 'pnpm' with version '$(pnpm --version)'"
 
     fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)
@@ -37,13 +43,6 @@ pnpmConfigHook() {
 
     chmod -R +w "$STORE_PATH"
 
-
-    # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
-    # any pnpm command would fail in that directory, the following disables this
-    pushd $HOME
-    pnpm config set manage-package-manager-versions false
-    popd
-
     pnpm config set store-dir "$STORE_PATH"
 
     # Prevent hard linking on file systems without clone support.
