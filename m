From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildNpmPackage: fix Git dependencies with structured attributes
Date: Sat, 01 Aug 2026 01:36:05 +0000
Message-ID: <547948.patch.306301d7d276@nixpkgs.nixlore.dev>
In-Reply-To: <547948@nixpkgs.nixlore.dev>
References: <547948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547948/commits/306301d7d2762ad432ec1d46fda5cb0b0159609e
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node-npm-build-npm-package-logic.patch makes npm prepare Git
dependencies with shell commands that read `stdenv`, `prefetchNpmDeps`
and `forceGitDeps` from the environment. With `__structuredAttrs = true`
attributes are not environment variables, so `$stdenv/setup` expanded
to `/setup`, failing the build, and `forceGitDeps` was ignored there.

Export `stdenv` and `forceGitDeps`, as is already done for
`prefetchNpmDeps`.
---
 .../node/build-npm-package/hooks/npm-config-hook.sh          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 5962f22b572e..0fa2e14a1e7f 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -5,6 +5,11 @@ npmConfigHook() {
 
     # Use npm patches in the nodejs package
     export NIX_NODEJS_BUILDNPMPACKAGE=1
+
+    # Read by node-npm-build-npm-package-logic.patch to prepare Git
+    # dependencies. `__structuredAttrs = true` doesn't export attributes.
+    export stdenv
+    export forceGitDeps
     export prefetchNpmDeps="@prefetchNpmDeps@"
 
     if [ -n "${npmRoot-}" ]; then
