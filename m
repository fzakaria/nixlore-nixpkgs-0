From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gg-jj:_0.29.0_=E2=86=92_0.37.2?=
Date: Mon, 02 Feb 2026 16:30:59 +0000
Message-ID: <486321.patch.911ddc68e427@nixpkgs.nixlore.dev>
In-Reply-To: <486321@nixpkgs.nixlore.dev>
References: <486321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486321/commits/911ddc68e427dc2eb021f751b3200f7f464eb191
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/gg-jj/package.nix             | 27 ++++---
 .../update-tauri-npm-to-match-cargo.patch     | 81 -------------------
 2 files changed, 14 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/by-name/gg/gg-jj/update-tauri-npm-to-match-cargo.patch

diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
index 1bc472337a58..b2200f878f5b 100644
--- a/pkgs/by-name/gg/gg-jj/package.nix
+++ b/pkgs/by-name/gg/gg-jj/package.nix
@@ -13,24 +13,21 @@
   webkitgtk_4_1,
   versionCheckHook,
   nix-update-script,
+  gitMinimal,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gg";
-  version = "0.29.0";
+  version = "0.37.2";
 
   src = fetchFromGitHub {
     owner = "gulbanana";
     repo = "gg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RFNROdPfJksxK5tOP1LOlV/di8AyeJbxwaIoWaZEaVU=";
+    hash = "sha256-xs8UmHKtu+fzNrw77JAifkxDOAx1w/UUKK/4rhWjf2I=";
   };
 
-  cargoRoot = "src-tauri";
-
-  buildAndTestSubdir = "src-tauri";
-
-  cargoHash = "sha256-AdatJNDqIoRHfaf81iFhOs2JGLIxy7agFJj96bFPj00=";
+  cargoHash = "sha256-iEWdN6xVXrZiAcsung9LrsTsJdx3cnlr6x3NMrKSi+k=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs)
@@ -39,14 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-ehXGLpCCN+BNqtwjEatcfR0kQHj5WOofTDR5mLSVW0U=";
+    hash = "sha256-jAzIaLRACIDjsn8bHTr3erBoC/02jz8xhyHpFxwH+Y4=";
   };
 
-  patches = [
-    # Remove after https://github.com/gulbanana/gg/pull/68 is released
-    ./update-tauri-npm-to-match-cargo.patch
-  ];
-
   nativeBuildInputs = [
     cargo-tauri.hook
     nodejs
@@ -64,6 +56,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  nativeCheckInputs = [
+    # Failing tests: Could not execute the git process, found in the OS path 'git'
+    gitMinimal
+  ];
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Attempted to create a NULL object.
+    "--skip=web::tests::integration_test"
+  ];
+
   env.OPENSSL_NO_VENDOR = true;
 
   postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/gg/gg-jj/update-tauri-npm-to-match-cargo.patch b/pkgs/by-name/gg/gg-jj/update-tauri-npm-to-match-cargo.patch
deleted file mode 100644
index ab26a756a514..000000000000
--- a/pkgs/by-name/gg/gg-jj/update-tauri-npm-to-match-cargo.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-From 627de4bd148229a1feb327262b9f0b2a75077ed3 Mon Sep 17 00:00:00 2001
-From: Mitchell Skaggs <skaggsm333@gmail.com>
-Date: Mon, 1 Sep 2025 19:02:19 -0500
-Subject: [PATCH] update `@tauri-apps/api` and `@tauri-apps/plugin-shell` to
- match Cargo versions
-
-In Tauri *CLI* versions >=2.8.0, the build fails if NPM and Cargo versions
-are not aligned. This is not a new requirement, this merely verifies an
-existing requirement. The CLI version in Nixpkgs was updated and now
-detects this already-existing error.
-
-This pulls the NPM versions up to match the existing Cargo versions
-without touching any other dependencies.
----
- package-lock.json | 18 +++++++++---------
- package.json      |  4 ++--
- 2 files changed, 11 insertions(+), 11 deletions(-)
-
-diff --git a/package-lock.json b/package-lock.json
-index 3affe19..ebe27e7 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -9,8 +9,8 @@
-       "version": "0.29.0",
-       "dependencies": {
-         "@catppuccin/palette": "^1.0.3",
--        "@tauri-apps/api": "^2.0.0-beta.0",
--        "@tauri-apps/plugin-shell": "^2.0.0-beta.0",
-+        "@tauri-apps/api": "^2.4.1",
-+        "@tauri-apps/plugin-shell": "2.2.1",
-         "feather-icons": "^4.29.1",
-         "modern-normalize": "^2.0.0"
-       },
-@@ -793,9 +793,9 @@
-       }
-     },
-     "node_modules/@tauri-apps/api": {
--      "version": "2.1.1",
--      "resolved": "https://registry.npmjs.org/@tauri-apps/api/-/api-2.1.1.tgz",
--      "integrity": "sha512-fzUfFFKo4lknXGJq8qrCidkUcKcH2UHhfaaCNt4GzgzGaW2iS26uFOg4tS3H4P8D6ZEeUxtiD5z0nwFF0UN30A==",
-+      "version": "2.4.1",
-+      "resolved": "https://registry.npmjs.org/@tauri-apps/api/-/api-2.4.1.tgz",
-+      "integrity": "sha512-5sYwZCSJb6PBGbBL4kt7CnE5HHbBqwH+ovmOW6ZVju3nX4E3JX6tt2kRklFEH7xMOIwR0btRkZktuLhKvyEQYg==",
-       "license": "Apache-2.0 OR MIT",
-       "funding": {
-         "type": "opencollective",
-@@ -1002,9 +1002,9 @@
-       }
-     },
-     "node_modules/@tauri-apps/plugin-shell": {
--      "version": "2.0.1",
--      "resolved": "https://registry.npmjs.org/@tauri-apps/plugin-shell/-/plugin-shell-2.0.1.tgz",
--      "integrity": "sha512-akU1b77sw3qHiynrK0s930y8zKmcdrSD60htjH+mFZqv5WaakZA/XxHR3/sF1nNv9Mgmt/Shls37HwnOr00aSw==",
-+      "version": "2.2.1",
-+      "resolved": "https://registry.npmjs.org/@tauri-apps/plugin-shell/-/plugin-shell-2.2.1.tgz",
-+      "integrity": "sha512-G1GFYyWe/KlCsymuLiNImUgC8zGY0tI0Y3p8JgBCWduR5IEXlIJS+JuG1qtveitwYXlfJrsExt3enhv5l2/yhA==",
-       "license": "MIT OR Apache-2.0",
-       "dependencies": {
-         "@tauri-apps/api": "^2.0.0"
-@@ -2054,4 +2054,4 @@
-       "license": "ISC"
-     }
-   }
--}
-\ No newline at end of file
-+}
-diff --git a/package.json b/package.json
-index 6000620..9d61871 100644
---- a/package.json
-+++ b/package.json
-@@ -14,8 +14,8 @@
-   },
-   "dependencies": {
-     "@catppuccin/palette": "^1.0.3",
--    "@tauri-apps/api": "^2.0.0-beta.0",
--    "@tauri-apps/plugin-shell": "^2.0.0-beta.0",
-+    "@tauri-apps/api": "^2.4.1",
-+    "@tauri-apps/plugin-shell": "2.2.1",
-     "feather-icons": "^4.29.1",
-     "modern-normalize": "^2.0.0"
-   },
