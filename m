From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mir: Drop custom updateScript
Date: Sun, 14 Dec 2025 21:07:50 +0000
Message-ID: <470844.patch.8a13ab5e0145@nixpkgs.nixlore.dev>
In-Reply-To: <470844@nixpkgs.nixlore.dev>
References: <470844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470844/commits/8a13ab5e0145f59080f3f6f0ce6fe06d07e949d2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can *kinda* hack together gitUpdater to do what we need... Not that pretty though.
---
 pkgs/servers/mir/common.nix | 27 ++++++++++++++++++++++++++-
 pkgs/servers/mir/update.sh  |  8 --------
 2 files changed, 26 insertions(+), 9 deletions(-)
 delete mode 100755 pkgs/servers/mir/update.sh

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 0f0ec736f8fe..5643188690f0 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -2,7 +2,10 @@
   stdenv,
   rustPlatform,
   lib,
+  common-updater-scripts,
   fetchFromGitHub,
+  genericUpdater,
+  gitUpdater,
   nixosTests,
   testers,
   cargo,
@@ -245,7 +248,29 @@ stdenv.mkDerivation (
         "mir-shell"
       ];
     }
-    // lib.optionalAttrs (!pinned) { updateScript = ./update.sh; };
+    // lib.optionalAttrs (!pinned) {
+      updateScript =
+        let
+          cusWithFlag = common-updater-scripts.overrideAttrs (oa: {
+            # Have to double-wrap it...
+            installPhase = oa.installPhase + ''
+              wrapProgram $out/bin/update-source-version \
+                --add-flag '--file=${lib.strings.removeSuffix "/common.nix" __curPos.file}/default.nix'
+            '';
+          });
+        in
+        # Attrs to update are in default.nix
+        (gitUpdater.override {
+          common-updater-scripts = cusWithFlag;
+          genericUpdater = genericUpdater.override {
+            common-updater-scripts = cusWithFlag;
+          };
+        })
+          {
+            rev-prefix = "v";
+            ignoredVersions = "-(dev|rc)$";
+          };
+    };
 
     meta = {
       description = "Display server and Wayland compositor developed by Canonical";
diff --git a/pkgs/servers/mir/update.sh b/pkgs/servers/mir/update.sh
deleted file mode 100755
index c018c6db7d2a..000000000000
--- a/pkgs/servers/mir/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq common-updater-scripts
-
-set -eou pipefail
-
-version="$(curl --silent "https://api.github.com/repos/canonical/mir/tags" | jq '.[0].name' --raw-output)"
-
-update-source-version mir "${version:1}" --file=./pkgs/servers/mir/default.nix
