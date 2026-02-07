From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-support/node/prefetch-npm-deps: prepare for structuredAttrs
Date: Sat, 07 Feb 2026 14:08:58 +0000
Message-ID: <487974.patch.611910f00c73@nixpkgs.nixlore.dev>
In-Reply-To: <487974@nixpkgs.nixlore.dev>
References: <487974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487974/commits/611910f00c7346dca1d2c923d45075b6b8ffd010
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move env variables into env, explicitly provide outputHash to
prefetch-npm-deps.
---
 .../node/prefetch-npm-deps/default.nix        | 44 ++++++++++---------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
index bfa8fb863e4b..12c56a58b6ec 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/prefetch-npm-deps/default.nix
@@ -263,7 +263,7 @@
             exit 1
           fi
 
-          prefetch-npm-deps $srcLockfile $out
+          outputHash="${hash_.outputHash}" prefetch-npm-deps $srcLockfile $out
 
           runHook postBuild
         '';
@@ -274,29 +274,31 @@
         # `{ "registry.example.com": "example-registry-bearer-token", ... }`
         impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
 
-        NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
-
-        # Fetcher version controls which features are enabled in prefetch-npm-deps
-        # Version 2+ enables packument fetching for workspace support
-        NPM_FETCHER_VERSION = toString fetcherVersion;
-
-        SSL_CERT_FILE =
-          if
-            (
-              hash_.outputHash == ""
-              || hash_.outputHash == lib.fakeSha256
-              || hash_.outputHash == lib.fakeSha512
-              || hash_.outputHash == lib.fakeHash
-            )
-          then
-            "${cacert}/etc/ssl/certs/ca-bundle.crt"
-          else
-            "/no-cert-file.crt";
+        env = {
+          NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
+
+          # Fetcher version controls which features are enabled in prefetch-npm-deps
+          # Version 2+ enables packument fetching for workspace support
+          NPM_FETCHER_VERSION = toString fetcherVersion;
+
+          SSL_CERT_FILE =
+            if
+              (
+                hash_.outputHash == ""
+                || hash_.outputHash == lib.fakeSha256
+                || hash_.outputHash == lib.fakeSha512
+                || hash_.outputHash == lib.fakeHash
+              )
+            then
+              "${cacert}/etc/ssl/certs/ca-bundle.crt"
+            else
+              "/no-cert-file.crt";
+        }
+        // forceGitDeps_
+        // forceEmptyCache_;
 
         outputHashMode = "recursive";
       }
       // hash_
-      // forceGitDeps_
-      // forceEmptyCache_
     );
 }
