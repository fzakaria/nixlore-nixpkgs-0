From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] npmHooks.npmBuildHook: Improve structuredAttrs support
Date: Thu, 05 Feb 2026 01:27:26 +0000
Message-ID: <487096.patch.6c8981ce4ceb@nixpkgs.nixlore.dev>
In-Reply-To: <487096@nixpkgs.nixlore.dev>
References: <487096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487096/commits/6c8981ce4cebf6a644384c4dfe5200d3907afd15
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So npmFlags can be structured
---
 .../node/build-npm-package/hooks/npm-build-hook.sh           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
index c341f672363a..4d6731538978 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
@@ -14,7 +14,10 @@ npmBuildHook() {
         exit 1
     fi
 
-    if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    local -a buildArray
+    concatTo buildArray npmBuildFlags npmBuildFlagsArray npmFlags npmFlagsArray
+
+    if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" "${buildArray[@]}"; then
         echo
         echo 'ERROR: `npm build` failed'
         echo
