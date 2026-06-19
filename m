From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci: add handling of problems only forbidden for new packages
Date: Fri, 19 Jun 2026 17:03:22 +0000
Message-ID: <533355.patch.daef35fd5320@nixpkgs.nixlore.dev>
In-Reply-To: <533355@nixpkgs.nixlore.dev>
References: <533355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533355/commits/daef35fd5320096576a834492027ab8824556ecd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml |  9 +++++++++
 ci/eval/default.nix        | 36 +++++++++++++++++++++++++++++++++++-
 2 files changed, 44 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 0b576a464220..0bb23abde674 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -244,6 +244,15 @@ jobs:
             --argstr evalSystem "$MATRIX_SYSTEM" \
             --out-link diff
 
+      - name: Check new packages for depreacted features
+        env:
+          MATRIX_SYSTEM: ${{ matrix.system }}
+        run: |
+          nix-build nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A eval.checkNewPackages \
+            --arg diffDir ./diff \
+            --argstr evalSystem "$MATRIX_SYSTEM" \
+            --out-link checked
+
       - name: Upload outpaths diff and stats
         uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7.0.1
         with:
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 2e8bec41ca5d..0ce9cd216892 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -92,6 +92,7 @@ let
       evalSystem ? builtins.currentSystem,
       # The path to the `paths.json` file from `attrpathsSuperset`
       attrpathFile ? "${attrpathsSuperset { inherit evalSystem; }}/paths.json",
+      extraNixpkgsConfig' ? extraNixpkgsConfig,
     }:
     let
       singleChunk = writeShellScript "single-chunk" ''
@@ -124,7 +125,7 @@ let
           --arg attrpathFile "${attrpathFile}" \
           --arg systems "[ \"$system\" ]" \
           --arg includeBroken ${lib.boolToString includeBroken} \
-          --argstr extraNixpkgsConfigJson ${lib.escapeShellArg (builtins.toJSON extraNixpkgsConfig)} \
+          --argstr extraNixpkgsConfigJson ${lib.escapeShellArg (builtins.toJSON extraNixpkgsConfig')} \
           -I ${nixpkgs} \
           -I ${attrpathFile} \
           > "$outputDir/result/$myChunk" \
@@ -217,6 +218,38 @@ let
 
   diff = callPackage ./diff.nix { };
 
+  checkNewPackages = {
+    # The system to evaluate.
+    # Note that this is intentionally not called `system`,
+    # because `--argstr system` would only be passed to the ci/default.nix file!
+    evalSystem ? builtins.currentSystem,
+    diffDir,
+  }: let
+      attrpathFile = "${runCommand "attrpathFile" {
+        # Don't depend on -dev outputs to reduce closure size for CI.
+        nativeBuildInputs = map lib.getBin [
+          jq
+        ];
+      } ''
+        mkdir -p $out
+        cat ${diffDir}/*/diff.json | jq '.added' > $out/${evalSystem}.json
+      ''}/${evalSystem}.json";
+     in
+      singleSystem {
+       inherit evalSystem attrpathFile;
+       extraNixpkgsConfig' = {
+            # List of problems that should fail for new packages
+            problems.matchers = lib.mkForce (
+              lib.optionals (!includeBroken) [
+                {
+                  kind = "broken";
+                  handler = "error";
+                }
+              ]
+            );
+       } // extraNixpkgsConfig;
+    };
+
   combine =
     {
       diffDir,
@@ -319,6 +352,7 @@ in
     attrpathsSuperset
     singleSystem
     diff
+    checkNewPackages
     combine
     compare
     # The above three are used by separate VMs in a GitHub workflow,
