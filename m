From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dep-scan: convert nixos test to runCommand
Date: Sun, 22 Nov 2026 09:45:29 +0000
Message-ID: <591673.patch.b456da878a75@nixpkgs.nixlore.dev>
In-Reply-To: <591673@nixpkgs.nixlore.dev>
References: <591673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591673/commits/b456da878a75970a23017b48beea67e371393fc8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix            |  1 -
 nixos/tests/dep-scan.nix             | 60 ----------------------------
 pkgs/by-name/de/dep-scan/package.nix | 46 ++++++++++++++++++++-
 3 files changed, 44 insertions(+), 63 deletions(-)
 delete mode 100644 nixos/tests/dep-scan.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f36bbf233ae8..2cd81532012f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -550,7 +550,6 @@ in
   deconz = runTest ./deconz.nix;
   deluge = runTest ./deluge.nix;
   dendrite = runTest ./matrix/dendrite.nix;
-  dep-scan = runTest ./dep-scan.nix;
   dependency-track = runTest ./dependency-track.nix;
   devpi-server = runTest ./devpi-server.nix;
   dex-oidc = runTest ./dex-oidc.nix;
diff --git a/nixos/tests/dep-scan.nix b/nixos/tests/dep-scan.nix
deleted file mode 100644
index 05298c004285..000000000000
--- a/nixos/tests/dep-scan.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-
-{
-  name = "owasp dep-scan test";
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
-      dep-scan
-      jq
-    ];
-
-    # code repo to scan for vulnerabilites, could be anything
-    # I just happened to pick the source of the package
-    environment.etc."dep-scan-source".source = pkgs.dep-scan.src;
-
-    # we need to download the database before the vm starts, otherwise
-    # the program will try to download them at runtime.
-    # https://github.com/owasp-dep-scan/dep-scan/issues/443
-    environment.etc."vdb/data.index.vdb6".source = pkgs.fetchurl {
-      url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.index.vdb6";
-      hash = "sha256-UyE0xiLT0T4ygBdEvDi4VQW/vxwalN6YV9EJ9RoLYy4=";
-    };
-    environment.etc."vdb/data.vdb6".source = pkgs.fetchurl {
-      url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.vdb6";
-      hash = "sha256-k5QIowFD8H/hwaRz1p8RXlFEIrKjnFUtxtZTfD67B+U=";
-    };
-    environment.etc."vdb/vdb.meta".source = pkgs.fetchurl {
-      url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/vdb.meta";
-      hash = "sha256-eQB0dHlNw31sKsRcVUByhIfuIN35+m3VAcBHIfusNPY=";
-    };
-    environment.variables = {
-      VDB_HOME = "/tmp/vdb";
-      # the cache will try to auto refresh if the age is met (requires internet access)
-      VDB_AGE_HOURS = 999999;
-    };
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      start_all()
-
-      # vdb needs to be copied to tmp as it needs to write to dir
-      # and etc is RO
-      machine.succeed('cp -rL /etc/vdb /tmp/vdb')
-      machine.succeed('depscan --src /etc/dep-scan-source --reports-dir /tmp/reports')
-      machine.succeed('jq . /tmp/reports/*.json')
-    '';
-}
diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 653252472b33..17be5521b61f 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   python3Packages,
   writableTmpDirAsHomeHook,
   cdxgen,
-  nixosTests,
+  jq,
+  runCommand,
   versionCheckHook,
 }:
 
@@ -87,7 +89,47 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ])
   ];
 
-  passthru.tests = { inherit (nixosTests) dep-scan; };
+  passthru = {
+    vdb = {
+      index = fetchurl {
+        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.index.vdb6";
+        hash = "sha256-UyE0xiLT0T4ygBdEvDi4VQW/vxwalN6YV9EJ9RoLYy4=";
+      };
+      data = fetchurl {
+        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.vdb6";
+        hash = "sha256-k5QIowFD8H/hwaRz1p8RXlFEIrKjnFUtxtZTfD67B+U=";
+      };
+      meta = fetchurl {
+        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/vdb.meta";
+        hash = "sha256-eQB0dHlNw31sKsRcVUByhIfuIN35+m3VAcBHIfusNPY=";
+      };
+    };
+
+    tests.scan =
+      runCommand "dep-scan-test"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            jq
+          ];
+        }
+        ''
+          mkdir -p vdb
+          cp ${finalAttrs.passthru.vdb.index} vdb/data.index.vdb6
+          cp ${finalAttrs.passthru.vdb.data} vdb/data.vdb6
+          cp ${finalAttrs.passthru.vdb.meta} vdb/vdb.meta
+
+          export VDB_HOME=$(pwd)/vdb
+          export VDB_AGE_HOURS=999999
+          export HOME=$(pwd)/home
+          mkdir -p "$HOME" reports
+
+          depscan --src ${finalAttrs.src} --reports-dir reports
+          jq . reports/*.json
+
+          touch $out
+        '';
+  };
 
   meta = {
     description = "Security and risk audit tool based on known vulnerabilities, advisories, and license limitations for project dependencies";
