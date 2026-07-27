From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flow-control: switch update script to `nix-update-script`
Date: Mon, 27 Jul 2026 12:52:04 +0000
Message-ID: <546296.patch.b31e3c3896db@nixpkgs.nixlore.dev>
In-Reply-To: <546296@nixpkgs.nixlore.dev>
References: <546296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546296/commits/b31e3c3896dbfdcf20d2dc582e9d52cd35e86d21
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow-control/package.nix |  3 ++-
 pkgs/by-name/fl/flow-control/update.sh   | 20 --------------------
 2 files changed, 2 insertions(+), 21 deletions(-)
 delete mode 100755 pkgs/by-name/fl/flow-control/update.sh

diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
index 5682a2b34d58..40c1155c718f 100644
--- a/pkgs/by-name/fl/flow-control/package.nix
+++ b/pkgs/by-name/fl/flow-control/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   stdenv,
   zig_0_15,
+  nix-update-script,
 }:
 let
   zig = zig_0_15;
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ zig ];
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   dontSetZigDefaultFlags = true;
   zigBuildFlags = [
diff --git a/pkgs/by-name/fl/flow-control/update.sh b/pkgs/by-name/fl/flow-control/update.sh
deleted file mode 100755
index 5a0f01c5a394..000000000000
--- a/pkgs/by-name/fl/flow-control/update.sh
+++ /dev/null
@@ -1,20 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash wget common-updater-scripts gnused
-
-latest_tag=$(list-git-tags --url=https://github.com/neurocyte/flow | sed 's/^v//' | tail -n 1)
-
-update-source-version flow-control "$latest_tag"
-
-mkdir -p src/syntax
-
-wget "https://raw.githubusercontent.com/neurocyte/flow/v${latest_tag}/build.zig.zon"
-wget -P src/syntax "https://raw.githubusercontent.com/neurocyte/flow/v${latest_tag}/src/syntax/build.zig.zon"
-
-nix --extra-experimental-features 'nix-command flakes' run github:Cloudef/zig2nix#zon2nix -- build.zig.zon
-mv build.zig.zon.nix pkgs/by-name/fl/flow-control/build.zig.zon.nix
-
-# strip file protocol
-sed -i '\|file = unpackZigArtifact { inherit name; artifact = /. + path; };|d' pkgs/by-name/fl/flow-control/build.zig.zon.nix
-nixfmt pkgs/by-name/fl/flow-control/build.zig.zon.nix
-
-rm -rf build.zig.zon build.zig.zon2json-lock src/
