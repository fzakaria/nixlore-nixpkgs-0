From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] blint: convert test to runCommand
Date: Sun, 08 Nov 2026 11:30:13 +0000
Message-ID: <584909.patch.a0e7c1e1b3a2@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909/commits/a0e7c1e1b3a2ba2bcaf282af39bc1c1f2896808a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:
https://github.com/NixOS/nixpkgs/pull/584909#issuecomment-6722337276
---
 nixos/tests/all-tests.nix         |  1 -
 nixos/tests/blint.nix             | 32 -------------------------------
 pkgs/by-name/bl/blint/package.nix | 19 ++++++++++++++++--
 3 files changed, 17 insertions(+), 35 deletions(-)
 delete mode 100644 nixos/tests/blint.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76a371534799..d816a570bc9a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -361,7 +361,6 @@ in
   bitbox-bridge = runTest ./bitbox-bridge.nix;
   bitcoind = runTest ./bitcoind.nix;
   bittorrent = runTest ./bittorrent.nix;
-  blint = runTest ./blint.nix;
   blockbook-frontend = runTest ./blockbook-frontend.nix;
   blocky = runTest ./blocky.nix;
   bluesky-pds = runTest ./bluesky-pds.nix;
diff --git a/nixos/tests/blint.nix b/nixos/tests/blint.nix
deleted file mode 100644
index 3438f4926f82..000000000000
--- a/nixos/tests/blint.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-
-{
-  name = "owasp blint test";
-
-  meta.maintainers =
-    with lib;
-    [
-      maintainers.ethancedwards8
-    ]
-    ++ teams.ngi.members;
-
-  containers.machine = {
-    environment.systemPackages = with pkgs; [
-      blint
-      jq
-    ];
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
-
-      machine.succeed('blint -i ${lib.getExe pkgs.ripgrep} -o /tmp/ripgrep')
-      machine.succeed('jq . /tmp/ripgrep/*.json')
-    '';
-}
diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 45f90806d528..17263c7cecfa 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -4,7 +4,10 @@
   python3Packages,
   fetchFromGitHub,
   writableTmpDirAsHomeHook,
-  nixosTests,
+
+  # tests
+  runCommand,
+  jq,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -71,7 +74,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_universal_binary_attributes_properties_per_slice"
   ];
 
-  passthru.tests = { inherit (nixosTests) blint; };
+  passthru.tests =
+    runCommand "blint-test"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          writableTmpDirAsHomeHook
+          jq
+        ];
+      }
+      ''
+        blint -i ${lib.getExe finalAttrs.finalPackage} -o blint
+        jq . blint/*.json | tee $out
+      '';
 
   meta = {
     description = "Binary Linter to check the security properties, and capabilities in executables";
