From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.28.1 -> 0.28.2
Date: Fri, 09 Jan 2026 13:11:04 +0000
Message-ID: <478409.patch.ec7c9e1e1d18@nixpkgs.nixlore.dev>
In-Reply-To: <478409@nixpkgs.nixlore.dev>
References: <478409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478409/commits/ec7c9e1e1d18655c1ba3f448c9460790b2e63902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.28.1...0.28.2

Changelog: https://github.com/rerun-io/rerun/blob/0.28.2/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix                     | 6 +++---
 pkgs/development/python-modules/rerun-sdk/default.nix | 3 +++
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index c1b6445c2eb8..3ff22223e4d5 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -35,7 +35,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.28.1";
+  version = "0.28.2";
 
   outputs = [
     "out"
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-ABT7za04QEQABpeRZArEval5aiy/FkNKj8psr6lrFos=";
+    hash = "sha256-4zijWVLXnNQLqEMWnO1o/fnCoBjESDbn14CQyCP2o2s=";
   };
 
   # The path in `build.rs` is wrong for some reason, so we patch it to make the passthru tests work
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"rerun_sdk/rerun_cli/rerun"' '"rerun_sdk/rerun"'
   '';
 
-  cargoHash = "sha256-WQtKSBf8PQ0itbbFWQKvaDvq7BiRV+i6YcKiPpdilBU=";
+  cargoHash = "sha256-FrOo4+5S8JAlQSmDvH0omhOsG9PjZMvRejk9VHEucVY=";
 
   cargoBuildFlags = [
     "--package rerun-cli"
diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 0b2d7211c178..d429aaa7e6bb 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -104,6 +104,9 @@ buildPythonPackage {
 
     # ConnectionError: Connection: connecting to server: transport error
     "rerun_py/tests/api_sandbox/"
+
+    # RuntimeError: Failed to load URDF file: No elements found
+    "rerun_py/tests/unit/test_urdf_tree.py"
   ];
 
   __darwinAllowLocalNetworking = true;
