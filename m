From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: 0.0.11 -> 0.0.12
Date: Sun, 20 Sep 2026 08:05:57 +0000
Message-ID: <565165.patch.f5c54b9732cc@nixpkgs.nixlore.dev>
In-Reply-To: <565165@nixpkgs.nixlore.dev>
References: <565165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565165/commits/f5c54b9732ccd699cbe70dd0c47c1badf3e3835c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ulyssa/iamb/compare/v0.0.11...v0.0.12

Changelog: https://github.com/ulyssa/iamb/releases/tag/v0.0.12
---
 ...rsion-limit-to-fix-matrix-sdk-sqlite.patch | 25 -------------------
 pkgs/by-name/ia/iamb/package.nix              | 14 +++++------
 2 files changed, 6 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch

diff --git a/pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch b/pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch
deleted file mode 100644
index 0f0dea263884..000000000000
--- a/pkgs/by-name/ia/iamb/0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 979dcc049c1d8b8b537ddf42133dba38ef17ee7f Mon Sep 17 00:00:00 2001
-From: azban <me@azban.net>
-Date: Sat, 21 Mar 2026 11:23:30 -0600
-Subject: [PATCH] increase recursion limit to fix matrix-sdk-sqlite
-
-This is a temporary fix for build errors in the matrix-sdk-sqlite dependency. A more durable fix should be checked for in https://github.com/matrix-org/matrix-rust-sdk/issues/6254.
----
- src/main.rs | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/main.rs b/src/main.rs
-index 0a316c7..794f838 100644
---- a/src/main.rs
-+++ b/src/main.rs
-@@ -15,6 +15,7 @@
- #![allow(clippy::needless_return)]
- #![allow(clippy::result_large_err)]
- #![allow(clippy::bool_assert_comparison)]
-+#![recursion_limit = "256"]
- use std::collections::VecDeque;
- use std::convert::TryFrom;
- use std::fmt::Display;
--- 
-2.51.2
-
diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index 8a15554b29cf..9a26767bc0ea 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -3,27 +3,25 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
-  writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iamb";
-  version = "0.0.11";
+  version = "0.0.12";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "ulyssa";
     repo = "iamb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nvEOtV1Y5K9E1Lj+bPnQ6k1AneDM9OT3RbV3Urm/1Qs=";
+    hash = "sha256-66DN5tIqR5ppTVDqo3xoG3gl6rZrnikLsls/hqXAhb8=";
   };
 
-  patches = [
-    ./0001-increase-recursion-limit-to-fix-matrix-sdk-sqlite.patch
-  ];
-
-  cargoHash = "sha256-uWYNFNoCiqw6gYuHZWmZmZVs7lKNvhzjwEyxgcbvv+8=";
+  cargoHash = "sha256-gtkloBKCFdKskKmHw0YWX/x13I/ZyUHycm/7ZrRQCBI=";
 
   nativeBuildInputs = [
     installShellFiles
