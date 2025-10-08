From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] leetcode-tui: address nixpkgs PR review feedback
Date: Wed, 08 Oct 2025 16:34:32 +0000
Message-ID: <449988.patch.4bdb61159b0c@nixpkgs.nixlore.dev>
In-Reply-To: <449988@nixpkgs.nixlore.dev>
References: <449988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449988/commits/4bdb61159b0c33afb3b0a98d21fac17c61548dfc
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unnecessary pkgs parameter from function arguments
- Add strictDeps = true for better dependency management
- Remove Darwin frameworks (Security, SystemConfiguration) - no longer needed
- Fix meta.with lib usage by removing 'with lib' and prefixing attributes
- Add explanatory comment for doCheck = false (tests require network access)
- Remove unnecessary flake.nix and flake.lock files

All changes maintain package functionality while following nixpkgs conventions.
---
 pkgs/by-name/le/leetcode-tui/flake.lock  | 56 ------------------------
 pkgs/by-name/le/leetcode-tui/flake.nix   | 31 -------------
 pkgs/by-name/le/leetcode-tui/package.nix | 31 +++++++------
 3 files changed, 15 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/by-name/le/leetcode-tui/flake.lock
 delete mode 100644 pkgs/by-name/le/leetcode-tui/flake.nix

diff --git a/pkgs/by-name/le/leetcode-tui/flake.lock b/pkgs/by-name/le/leetcode-tui/flake.lock
deleted file mode 100644
index 8273b7c478ee..000000000000
--- a/pkgs/by-name/le/leetcode-tui/flake.lock
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  "nodes": {
-    "flake-utils": {
-      "inputs": {
-        "systems": "systems"
-      },
-      "locked": {
-        "lastModified": 1731533236,
-        "narHash": "sha256-l0KFg5HjrsfsO/JpG+r7fRrqm12kzFHyUHqHCVpMMbI=",
-        "owner": "numtide",
-        "repo": "flake-utils",
-        "rev": "11707dc2f618dd54ca8739b309ec4fc024de578b",
-        "type": "github"
-      },
-      "original": {
-        "owner": "numtide",
-        "repo": "flake-utils",
-        "type": "github"
-      }
-    },
-    "nixpkgs": {
-      "locked": {
-        "path": "../../../..",
-        "type": "path"
-      },
-      "original": {
-        "path": "../../../..",
-        "type": "path"
-      },
-      "parent": []
-    },
-    "root": {
-      "inputs": {
-        "flake-utils": "flake-utils",
-        "nixpkgs": "nixpkgs"
-      }
-    },
-    "systems": {
-      "locked": {
-        "lastModified": 1681028828,
-        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
-        "owner": "nix-systems",
-        "repo": "default",
-        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
-        "type": "github"
-      },
-      "original": {
-        "owner": "nix-systems",
-        "repo": "default",
-        "type": "github"
-      }
-    }
-  },
-  "root": "root",
-  "version": 7
-}
diff --git a/pkgs/by-name/le/leetcode-tui/flake.nix b/pkgs/by-name/le/leetcode-tui/flake.nix
deleted file mode 100644
index 002f7e563a9c..000000000000
--- a/pkgs/by-name/le/leetcode-tui/flake.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  description = "Terminal UI for LeetCode";
-
-  inputs = {
-    nixpkgs.url = "path:../../../..";
-    flake-utils.url = "github:numtide/flake-utils";
-  };
-
-  outputs = { self, nixpkgs, flake-utils }:
-    flake-utils.lib.eachDefaultSystem (system:
-      let
-        pkgs = import nixpkgs { inherit system; };
-        leetcode-tui = pkgs.callPackage ./package.nix { pkgs = pkgs; };
-      in {
-        packages = {
-          default = leetcode-tui;
-          leetcode-tui = leetcode-tui;
-        };
-        apps = {
-          default = {
-            type = "app";
-            program = "${leetcode-tui}/bin/leetui";
-          };
-          leetcode-tui = {
-            type = "app";
-            program = "${leetcode-tui}/bin/leetui";
-          };
-        };
-      }
-    );
-}
diff --git a/pkgs/by-name/le/leetcode-tui/package.nix b/pkgs/by-name/le/leetcode-tui/package.nix
index 7f1d0972ac5e..e9e8cf0335ab 100644
--- a/pkgs/by-name/le/leetcode-tui/package.nix
+++ b/pkgs/by-name/le/leetcode-tui/package.nix
@@ -1,10 +1,10 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, openssl
-, stdenv
-, pkgs
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage {
@@ -26,22 +26,21 @@ rustPlatform.buildRustPackage {
     "leetcode-tui-rs"
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
     openssl
-  ]
-  ++ lib.optionals stdenv.isDarwin [
-    pkgs.darwin.apple_sdk.frameworks.Security
-    pkgs.darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
+  # Tests require network access to LeetCode API
   doCheck = false;
 
-  meta = with lib; {
-    description = "Terminal UI for LeetCode - browse stats and manage problems from the terminal";
+  meta = {
+    description = "Terminal UI for LeetCode stats problems";
     longDescription = ''
       A lightweight, interactive terminal user interface for LeetCode that allows you to:
       - Browse questions grouped by categories
@@ -55,9 +54,9 @@ rustPlatform.buildRustPackage {
       maintaining full functionality for competitive programming practice.
     '';
     homepage = "https://github.com/akarsh1995/leetcode-tui";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "leetui";
-    platforms = platforms.all;
-    maintainers = with maintainers; [ Ra77a3l3-jar ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Ra77a3l3-jar ];
   };
 }
