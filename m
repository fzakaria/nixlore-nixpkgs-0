From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npmBuildHook: fix logging of the build command
Date: Fri, 13 Feb 2026 20:08:17 +0000
Message-ID: <490207.patch.652d2da18224@nixpkgs.nixlore.dev>
In-Reply-To: <490207@nixpkgs.nixlore.dev>
References: <490207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490207/commits/652d2da1822415c76c3a27b1993d36a3b1add9d6
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command `npm run` is wrongly logged as `npm build`. Fix it. Also,
the build script can be overridden, so log what is actually used:

  npm run $npmBuildScript [...]
---
 .../node/build-npm-package/hooks/npm-build-hook.sh              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
index c341f672363a..0304dc88765a 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
@@ -16,7 +16,7 @@ npmBuildHook() {
 
     if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
         echo
-        echo 'ERROR: `npm build` failed'
+        echo "ERROR: \`npm run $npmBuildScript [...]\` failed"
         echo
         echo "Here are a few things you can try, depending on the error:"
         echo "1. Make sure your build script ($npmBuildScript) exists"
