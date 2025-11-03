From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: add allowInsecure parameter
Date: Mon, 03 Nov 2025 23:56:18 +0000
Message-ID: <458283.patch.ebb4946a546b@nixpkgs.nixlore.dev>
In-Reply-To: <458283@nixpkgs.nixlore.dev>
References: <458283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458283/commits/ebb4946a546bf15c82b9bd308f476f88d3c2e294
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow to prevent insecure packages from being evaluated
---
 ci/eval/chunk.nix    | 3 ++-
 ci/eval/default.nix  | 3 +++
 ci/eval/outpaths.nix | 3 ++-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/ci/eval/chunk.nix b/ci/eval/chunk.nix
index e1759c2c6615..dfca25554ece 100644
--- a/ci/eval/chunk.nix
+++ b/ci/eval/chunk.nix
@@ -7,6 +7,7 @@
   chunkSize,
   myChunk,
   includeBroken,
+  includeInsecure,
   systems,
   extraNixpkgsConfigJson,
 }:
@@ -17,7 +18,7 @@ let
 
   unfiltered = import ./outpaths.nix {
     inherit path;
-    inherit includeBroken systems;
+    inherit includeBroken includeInsecure systems;
     extraNixpkgsConfig = builtins.fromJSON extraNixpkgsConfigJson;
   };
 
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index b8d3d3224a04..755f4b21bdd1 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -26,6 +26,8 @@
   quickTest ? false,
   # Don't try to eval packages marked as broken.
   includeBroken ? false,
+  # Don't try to eval packages marked as insecure.
+  includeInsecure ? true,
   # Customize the config used to evaluate nixpkgs
   extraNixpkgsConfig ? { },
 }:
@@ -123,6 +125,7 @@ let
           --arg attrpathFile "${attrpathFile}" \
           --arg systems "[ \"$system\" ]" \
           --arg includeBroken ${lib.boolToString includeBroken} \
+          --arg includeInsecure ${lib.boolToString includeInsecure} \
           --argstr extraNixpkgsConfigJson ${lib.escapeShellArg (builtins.toJSON extraNixpkgsConfig)} \
           -I ${nixpkgs} \
           -I ${attrpathFile} \
diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index 9abe08e1b165..7d02c53665c5 100644
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -4,6 +4,7 @@
 
 {
   includeBroken ? true, # set this to false to exclude meta.broken packages from the output
+  includeInsecure ? true, # set this to false to exclude packages marked as insecure from the output
   path ? ./../..,
 
   # used by ./attrpaths.nix
@@ -29,7 +30,7 @@ let
             allowAliases = false;
             allowBroken = includeBroken;
             allowUnfree = true;
-            allowInsecurePredicate = x: true;
+            allowInsecurePredicate = x: includeInsecure;
             allowVariants = !attrNamesOnly;
             checkMeta = true;
 
