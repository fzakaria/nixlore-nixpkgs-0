From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Mon, 16 Nov 2026 14:05:49 +0000
Message-ID: <589038.patch.dd4ed26f1121@nixpkgs.nixlore.dev>
In-Reply-To: <589038@nixpkgs.nixlore.dev>
References: <589038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589038/commits/dd4ed26f1121ca6cffc3a108147710d303ab230c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/element-hq/matrix-authentication-service/releases/tag/v1.29.0
(cherry picked from commit 353a9b5cff353e8e6805ee85c81a50c5e8f34d58)
---
 .../matrix-authentication-service/package.nix |  9 ++++----
 .../remove-runtime.patch                      | 21 ++++++++++++-------
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index fc027fd24c71..9719c86663d1 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -22,29 +22,28 @@ let
 in
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
-  version = "1.28.0";
+  version = "1.29.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "matrix-authentication-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Q4gWJwouMh0DUGEq5bTh0hAHoBw6vBoiEloeRVIeq4=";
+    hash = "sha256-ZF7hG8ObUby+5FvZt0xpeW0zpGXjW9hoCpn0lX2wc7c=";
   };
 
   patches = [ ./remove-runtime.patch ];
 
-  cargoHash = "sha256-ivDvkTlrxdKRvnqAQGjLODFcMqIHPmm5L+zNIEoJ/0U=";
+  cargoHash = "sha256-mJOPX08G+s6V/6NFwQxRuXTDIDiANE33lqve5uptBTQ=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
       version
       src
-      patches
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-tbSKI3W/gceZLmv+Ol0MNp2a0gmbKc7imMnTRkFDKHI=";
+    hash = "sha256-nTBLC6nNbXWEQfM6WOabWwQiIC8dyjKF2Hj86PMG/fs=";
   };
 
   pnpmRoot = "frontend";
diff --git a/pkgs/by-name/ma/matrix-authentication-service/remove-runtime.patch b/pkgs/by-name/ma/matrix-authentication-service/remove-runtime.patch
index 5fec4d945b30..512a7dcea125 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/remove-runtime.patch
+++ b/pkgs/by-name/ma/matrix-authentication-service/remove-runtime.patch
@@ -1,25 +1,32 @@
 diff --git a/package.json b/package.json
+index 78c815148..cbfa07ade 100644
 --- a/package.json
 +++ b/package.json
-@@ -5,8 +5 @@
+@@ -2,13 +2,6 @@
+   "name": "matrix-authentication-service",
+   "private": true,
+   "packageManager": "pnpm@11.28.9+sha512.35421cea2720eca3f5ad722b67e8ef18f4d3cd4745ed2fcfeb0dc288d4e9437fad3870d91ee6e83f268f0f6f7e0f62723317b19617bb45ee4333172ef51159f8",
 -  "devEngines": {
 -    "runtime": {
 -      "name": "node",
--      "version": "24.15.0",
+-      "version": "24.22.1",
 -      "onFail": "download"
 -    }
 -  },
    "devDependencies": {
+     "@localazy/cli": "^2.0.12",
+     "semver": "^7.8.5"
 diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index 45fee3ff9..9b9993295 100644
 --- a/pnpm-lock.yaml
 +++ b/pnpm-lock.yaml
-@@ -14,9 +14,6 @@ importers:
+@@ -16,9 +16,6 @@ importers:
        '@localazy/cli':
-         specifier: ^2.0.11
-         version: 2.0.11
+         specifier: ^2.0.12
+         version: 2.0.12
 -      node:
--        specifier: runtime:24.15.0
--        version: runtime:24.15.0
+-        specifier: runtime:24.22.1
+-        version: runtime:24.22.1
        semver:
          specifier: ^7.8.5
          version: 7.8.5
