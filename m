From: "Uluc Sengil" <uluc.sengil@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchNpmDeps: Remove hardcoded SSL_CERT_FILE to allow building behind a corporate proxy
Date: Tue, 16 Sep 2025 14:36:38 +0000
Message-ID: <443454.patch.42f5bd248685@nixpkgs.nixlore.dev>
In-Reply-To: <443454@nixpkgs.nixlore.dev>
References: <443454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443454/commits/42f5bd2486851cadf2b87c938513d6fe8ed080ea
X-GitHub-Login: ulucs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-npm-deps/default.nix           | 32 ++++---------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
index c8c4a9030163..a18f18e5dbec 100644
--- a/pkgs/build-support/node/fetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-npm-deps/default.nix
@@ -195,17 +195,6 @@
       ...
     }@args:
     let
-      hash_ =
-        if hash != "" then
-          {
-            outputHash = hash;
-          }
-        else
-          {
-            outputHash = "";
-            outputHashAlgo = "sha256";
-          };
-
       forceGitDeps_ = lib.optionalAttrs forceGitDeps { FORCE_GIT_DEPS = true; };
       forceEmptyCache_ = lib.optionalAttrs forceEmptyCache { FORCE_EMPTY_CACHE = true; };
     in
@@ -214,7 +203,10 @@
       // {
         inherit name;
 
-        nativeBuildInputs = nativeBuildInputs ++ [ prefetch-npm-deps ];
+        nativeBuildInputs = nativeBuildInputs ++ [
+          prefetch-npm-deps
+          cacert
+        ];
 
         buildPhase = ''
           runHook preBuild
@@ -243,22 +235,10 @@
         # `{ "registry.example.com": "example-registry-bearer-token", ... }`
         impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_TOKENS" ];
 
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
-
+        outputHash = hash;
+        ${lib.optionalDrvAttr (hash == "") "outputHashAlgo"} = "sha256";
         outputHashMode = "recursive";
       }
-      // hash_
       // forceGitDeps_
       // forceEmptyCache_
     );
