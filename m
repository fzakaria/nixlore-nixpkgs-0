From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] stdenv: fix replaceStdenv evaluation
Date: Sat, 18 Jul 2026 21:46:21 +0000
Message-ID: <543332.patch.3d537076cb57@nixpkgs.nixlore.dev>
In-Reply-To: <543332@nixpkgs.nixlore.dev>
References: <543332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543332/commits/3d537076cb57833c846c16b17458e13df92455c5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass empty crossOverlays from the custom stdenv bootstrap and cover it with a regression test.

Assisted-by: codex with gpt-5.6-sol-high
---
 pkgs/stdenv/custom/default.nix  |  1 +
 pkgs/test/top-level/default.nix | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index b6fefa7c912e..4bbeb46433f5 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -16,6 +16,7 @@ let
       crossSystem
       overlays
       ;
+    crossOverlays = [ ];
     # Remove config.replaceStdenv to ensure termination.
     config = removeAttrs config [ "replaceStdenv" ];
   };
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index 7d21549c9107..87221deb0f58 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -83,6 +83,23 @@ lib.recurseIntoAttrs {
     assert appended.makeWrapper ? __spliced;
     pkgs.emptyFile;
 
+  replaceStdenv =
+    let
+      replacedPkgs = nixpkgsFun {
+        localSystem = {
+          inherit (pkgs.stdenv.buildPlatform) system;
+        };
+        config.replaceStdenv =
+          { pkgs }:
+          pkgs.stdenv
+          // {
+            wasReplaced = true;
+          };
+      };
+    in
+    assert replacedPkgs.stdenv.wasReplaced;
+    pkgs.emptyFile;
+
   massRebuildVariantComposition =
     let
       variants = [
