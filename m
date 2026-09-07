From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNpmPackage: propagate default npmPruneFlags
Date: Mon, 07 Sep 2026 10:55:13 +0000
Message-ID: <560838.patch.9bf7f777b4bd@nixpkgs.nixlore.dev>
In-Reply-To: <560838@nixpkgs.nixlore.dev>
References: <560838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560838/commits/9bf7f777b4bd33e1d03d300bc121639e3ccf37cf
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Function argument defaults are not added to the attribute set captured by
@args. As a result, npmPruneFlags did not reach the derivation when it
defaulted to npmInstallFlags, allowing npm prune to reinstall dependencies
that npm ci had omitted.

Explicitly propagate npmPruneFlags so the prune hook receives the declared
default.

Assisted-by: Pi coding agent (gpt-5.6-sol)
---
 pkgs/build-support/node/build-npm-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index 1e316d1be9c6..ad0958f7c525 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -87,7 +87,7 @@ lib.extendMkDerivation {
       };
     in
     {
-      inherit npmDeps npmBuildScript;
+      inherit npmDeps npmBuildScript npmPruneFlags;
 
       env = (args.env or { }) // {
         NIX_NPM_FETCHER_VERSION = npmDepsFetcherVersion;
