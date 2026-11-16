From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slipshow: convert nixos test to runCommand
Date: Mon, 16 Nov 2026 09:14:16 +0000
Message-ID: <588937.patch.4c79f1b24dca@nixpkgs.nixlore.dev>
In-Reply-To: <588937@nixpkgs.nixlore.dev>
References: <588937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588937/commits/4c79f1b24dca097e5dd8af98af9dbb1157adbda4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 -
 nixos/tests/slipshow.nix             | 33 -----------------
 pkgs/by-name/sl/slipshow/package.nix | 55 +++++++++++++++++++++++++---
 3 files changed, 49 insertions(+), 40 deletions(-)
 delete mode 100644 nixos/tests/slipshow.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8bd5c75b63f1..bb4fca005521 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1699,7 +1699,6 @@ in
   sing-box = runTest ./sing-box.nix;
   sks = runTest ./sks.nix;
   slimserver = runTest ./slimserver.nix;
-  slipshow = runTest ./slipshow.nix;
   slurm = runTest ./slurm.nix;
   slurm-pam = runTest ./slurm-pam.nix;
   smokeping = runTest ./smokeping.nix;
diff --git a/nixos/tests/slipshow.nix b/nixos/tests/slipshow.nix
deleted file mode 100644
index c8bd4158af5b..000000000000
--- a/nixos/tests/slipshow.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-{
-  name = "slipshow presentation test";
-
-  meta.maintainers = with lib.maintainers; [ ethancedwards8 ];
-
-  containers.machine = {
-    environment.systemPackages = with pkgs; [ slipshow ];
-
-    environment.etc."slipshow".source = pkgs.fetchFromGitHub {
-      owner = "meithecatte";
-      repo = "bbslides";
-      rev = "ce1c08cafa71ae36dda8cc581956548b8386ae16";
-      hash = "sha256-sOydmvtDeMhNejDkwlsXdrbwtqN6lcNnzTnGzBVRFxA=";
-    };
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
-
-      # it may take around a minute to compile the file and serve it
-      machine.succeed("slipshow serve -p 6000 /etc/slipshow/bbslides.md &>/dev/null &")
-
-      machine.wait_for_open_port(6000)
-      machine.succeed("curl -i 0.0.0.0:6000")
-    '';
-}
diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
index 84f1db624f73..ec6a4039b7b8 100644
--- a/pkgs/by-name/sl/slipshow/package.nix
+++ b/pkgs/by-name/sl/slipshow/package.nix
@@ -3,24 +3,27 @@
   ocamlPackages,
   fetchFromGitHub,
   versionCheckHook,
-  nixosTests,
+
+  curl,
+  runCommand,
+
   nix-update-script,
 }:
 
-ocamlPackages.buildDunePackage rec {
+ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "slipshow";
   version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "panglesd";
     repo = "slipshow";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6i7zbfk0uBgwoXlg5fLvC+onZMYKBJwUd74FUakt3jc=";
   };
 
   postPatch = ''
     substituteInPlace ./src/cli/main.ml \
-      --replace-fail '%%VERSION%%' '${version}'
+      --replace-fail '%%VERSION%%' '${finalAttrs.version}'
   '';
 
   nativeBuildInputs = with ocamlPackages; [
@@ -56,7 +59,47 @@ ocamlPackages.buildDunePackage rec {
   doInstallCheck = true;
 
   passthru = {
-    tests = { inherit (nixosTests) slipshow; };
+    sampleSlides = fetchFromGitHub {
+      owner = "meithecatte";
+      repo = "bbslides";
+      rev = "ce1c08cafa71ae36dda8cc581956548b8386ae16";
+      hash = "sha256-Y8wEM7MNk7R5ngb1fvFQpy7R0Ezlj/a2E/cwDOqOOvw=";
+      postFetch = ''
+        sed -i \
+          -e '1s|<script src="drawTM.js"></script>|---\njs: drawTM.js\n---|' \
+          -e 's|<img src="bbchallenge_logo.svg">|![](bbchallenge_logo.svg)|' \
+          $out/bbslides.md
+      '';
+    };
+    tests.compile =
+      runCommand "slipshow-test-compile"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          slipshow compile ${finalAttrs.passthru.sampleSlides}/bbslides.md -o $out
+          grep -F "The Busy Beaver Challenge" $out
+        '';
+    tests.serve =
+      runCommand "slipshow-test-serve"
+        {
+          nativeBuildInputs = [
+            curl
+            finalAttrs.finalPackage
+          ];
+          __darwinAllowLocalNetworking = true;
+        }
+        ''
+          cp -r ${finalAttrs.passthru.sampleSlides} sample
+          chmod +w -R sample
+
+          slipshow serve -p 1984 sample/bbslides.md &>/dev/null &
+          server_pid=$!
+          trap 'kill $server_pid 2>/dev/null || true' EXIT
+
+          curl -sf --retry 30 --retry-delay 1 --retry-connrefused -m 30 http://localhost:1984 | grep slipshow > /dev/null
+          touch $out
+        '';
     updateScript = nix-update-script { };
   };
 
@@ -69,4 +112,4 @@ ocamlPackages.buildDunePackage rec {
     teams = [ lib.teams.ngi ];
     mainProgram = "slipshow";
   };
-}
+})
