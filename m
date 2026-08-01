From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fetchNpmDeps: assert fetcherVersion is not higher than latest version
Date: Sat, 01 Aug 2026 21:32:23 +0000
Message-ID: <548225.patch.553fb879c3f8@nixpkgs.nixlore.dev>
In-Reply-To: <548225@nixpkgs.nixlore.dev>
References: <548225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548225/commits/553fb879c3f8d84396b45e1b322924086356173e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we introduce version 3, current packages that use the non-existent
version 3 will get their hashes broken. Prevent stupid LLMs from
introducing more trouble when hallucinating more non-existent versions.
---
 .../node/prefetch-npm-deps/default.nix            | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/default.nix b/pkgs/build-support/node/prefetch-npm-deps/default.nix
index eb73907343de..2875c9291dec 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/default.nix
+++ b/pkgs/build-support/node/prefetch-npm-deps/default.nix
@@ -300,8 +300,19 @@
           NIX_NPM_REGISTRY_OVERRIDES = npmRegistryOverridesString;
 
           # Fetcher version controls which features are enabled in prefetch-npm-deps
-          # Version 2+ enables packument fetching for workspace support
-          NPM_FETCHER_VERSION = toString fetcherVersion;
+          NPM_FETCHER_VERSION =
+            let
+              # Increment when we introduce a new version.
+              validFetcherVersions = [
+                1 # Initial version
+                2 # enables packument fetching for workspace support
+              ];
+            in
+            assert lib.assertMsg (lib.elem fetcherVersion validFetcherVersions)
+              "fetchNpmDeps: fetcher version must be one of: ${
+                lib.concatMapStringsSep ", " toString validFetcherVersions
+              }.";
+            (toString fetcherVersion);
 
           SSL_CERT_FILE =
             if
