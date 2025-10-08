From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] leetcode-tui: fix Darwin build by correcting apple_sdk framework access
Date: Wed, 08 Oct 2025 16:34:31 +0000
Message-ID: <449988.patch.844607342d3a@nixpkgs.nixlore.dev>
In-Reply-To: <449988@nixpkgs.nixlore.dev>
References: <449988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449988/commits/844607342d3adde739a2fe3befaf449ff258ca0b
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix package.nix to use pkgs parameter instead of darwin for framework access
- Update flake.nix to support multiple systems using flake-utils
- Add flake-utils dependency to enable cross-platform builds
---
 pkgs/by-name/le/leetcode-tui/flake.lock  | 34 ++++++++++++++++++
 pkgs/by-name/le/leetcode-tui/flake.nix   | 44 +++++++++++-------------
 pkgs/by-name/le/leetcode-tui/package.nix | 20 +++++------
 3 files changed, 64 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/le/leetcode-tui/flake.lock b/pkgs/by-name/le/leetcode-tui/flake.lock
index c48f561ba545..8273b7c478ee 100644
--- a/pkgs/by-name/le/leetcode-tui/flake.lock
+++ b/pkgs/by-name/le/leetcode-tui/flake.lock
@@ -1,5 +1,23 @@
 {
   "nodes": {
+    "flake-utils": {
+      "inputs": {
+        "systems": "systems"
+      },
+      "locked": {
+        "lastModified": 1731533236,
+        "narHash": "sha256-l0KFg5HjrsfsO/JpG+r7fRrqm12kzFHyUHqHCVpMMbI=",
+        "owner": "numtide",
+        "repo": "flake-utils",
+        "rev": "11707dc2f618dd54ca8739b309ec4fc024de578b",
+        "type": "github"
+      },
+      "original": {
+        "owner": "numtide",
+        "repo": "flake-utils",
+        "type": "github"
+      }
+    },
     "nixpkgs": {
       "locked": {
         "path": "../../../..",
@@ -13,8 +31,24 @@
     },
     "root": {
       "inputs": {
+        "flake-utils": "flake-utils",
         "nixpkgs": "nixpkgs"
       }
+    },
+    "systems": {
+      "locked": {
+        "lastModified": 1681028828,
+        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
+        "owner": "nix-systems",
+        "repo": "default",
+        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
+        "type": "github"
+      },
+      "original": {
+        "owner": "nix-systems",
+        "repo": "default",
+        "type": "github"
+      }
     }
   },
   "root": "root",
diff --git a/pkgs/by-name/le/leetcode-tui/flake.nix b/pkgs/by-name/le/leetcode-tui/flake.nix
index d9ebf0bdf878..002f7e563a9c 100644
--- a/pkgs/by-name/le/leetcode-tui/flake.nix
+++ b/pkgs/by-name/le/leetcode-tui/flake.nix
@@ -3,31 +3,29 @@
 
   inputs = {
     nixpkgs.url = "path:../../../..";
+    flake-utils.url = "github:numtide/flake-utils";
   };
 
-  outputs =
-    { self, nixpkgs }:
-    let
-      system = "x86_64-linux";
-      pkgs = nixpkgs.legacyPackages.${system};
-      leetcode-tui = pkgs.callPackage ./package.nix { };
-    in
-    {
-      packages.${system} = {
-        default = leetcode-tui;
-        leetcode-tui = leetcode-tui;
-      };
-
-      apps.${system} = {
-        default = {
-          type = "app";
-          program = "${leetcode-tui}/bin/leetui";
+  outputs = { self, nixpkgs, flake-utils }:
+    flake-utils.lib.eachDefaultSystem (system:
+      let
+        pkgs = import nixpkgs { inherit system; };
+        leetcode-tui = pkgs.callPackage ./package.nix { pkgs = pkgs; };
+      in {
+        packages = {
+          default = leetcode-tui;
+          leetcode-tui = leetcode-tui;
         };
-
-        leetcode-tui = {
-          type = "app";
-          program = "${leetcode-tui}/bin/leetui";
+        apps = {
+          default = {
+            type = "app";
+            program = "${leetcode-tui}/bin/leetui";
+          };
+          leetcode-tui = {
+            type = "app";
+            program = "${leetcode-tui}/bin/leetui";
+          };
         };
-      };
-    };
+      }
+    );
 }
diff --git a/pkgs/by-name/le/leetcode-tui/package.nix b/pkgs/by-name/le/leetcode-tui/package.nix
index b871c180f90a..7f1d0972ac5e 100644
--- a/pkgs/by-name/le/leetcode-tui/package.nix
+++ b/pkgs/by-name/le/leetcode-tui/package.nix
@@ -1,11 +1,10 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  stdenv,
-  darwin,
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, openssl
+, stdenv
+, pkgs
 }:
 
 rustPlatform.buildRustPackage {
@@ -21,7 +20,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-JJMsJxadEHgo7Xk57zsjchEYZPUL31eJ3BmDA/f4rxI=";
 
-  # Ensure openssl-sys uses Nix's OpenSSL and build the right workspace member
   OPENSSL_NO_VENDOR = 1;
   cargoBuildFlags = [
     "-p"
@@ -36,8 +34,8 @@ rustPlatform.buildRustPackage {
     openssl
   ]
   ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.SystemConfiguration
+    pkgs.darwin.apple_sdk.frameworks.Security
+    pkgs.darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
   doCheck = false;
