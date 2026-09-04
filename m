From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf_data_converter: 0-unstable-2026-03-10 -> 0-unstable-2026-09-02
Date: Fri, 04 Sep 2026 10:32:02 +0000
Message-ID: <559851.patch.0b66da58f33f@nixpkgs.nixlore.dev>
In-Reply-To: <559851@nixpkgs.nixlore.dev>
References: <559851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559851/commits/0b66da58f33fdda17338721e74f586e1f60d72f1
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, switch to bazel_9, as bazel_7 is about to be deprecated.
---
 .../pe/perf_data_converter/package.nix        | 31 +++++++------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index d602f6b51cb0..e5987525a26f 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildBazelPackage,
   fetchFromGitHub,
-  bazel_7,
+  bazel_9,
   jdk,
   elfutils,
   libcap,
@@ -14,37 +14,29 @@ let
   registry = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazel-central-registry";
-    rev = "dc643526b97838ffe421b833dd8b9c95e71702e8";
-    hash = "sha256-SLtrNU5uEt8rRJDUdV/IaI37CujsTHLlE31l2zYoRss=";
+    rev = "0aeaaaeee4bb913e21853a0ee0b935b2c114ae3f";
+    hash = "sha256-OZjzzwO2+SmlhJvkTaW26gNvmZx0amCLF6e6MGJkRlI=";
   };
 in
 buildBazelPackage {
   pname = "perf_data_converter";
-  version = "0-unstable-2026-03-10";
+  version = "0-unstable-2026-09-02";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "perf_data_converter";
-    rev = "e2c2da7494e1c6cb8bb343c1bb3023ee3f37ab38";
-    hash = "sha256-3YaaEQBlNenJihlEkAI3s4WyjOpWpV9rsfLyvubvfMU=";
+    rev = "d4ea56c0c9c0c3f197e26a0161a5a0d9580d5ba7";
+    hash = "sha256-qimXlAB4mk7TagnHWG2n+4aRX1fhtisSXFhbNvQw4UI=";
   };
 
-  bazel = bazel_7;
+  bazel = bazel_9;
   bazelFlags = [
     "--registry"
     "file://${registry}"
   ];
 
   fetchAttrs = {
-    preInstall = ''
-      rm -rf $bazelOut/external/rules_shell~~sh_configure~local_config_shell
-    '';
-    hash =
-      {
-        aarch64-linux = "sha256-BlNTjS78QNuoiyIUFDmY5HeqIRJRVZQfrk5Y7+Q2DGo=";
-        x86_64-linux = "sha256-jOepM+Lor5RRIQEmdkwf3IJ1AAfbVq2VjMuwqjyfOio=";
-      }
-      .${system} or (throw "No hash for system: ${system}");
+    hash = "sha256-aiKFVuOWi9/Ex+7+2L0Sb8ac9tqqVc4zRW+fLjOHtWI=";
   };
 
   nativeBuildInputs = [ jdk ];
@@ -54,8 +46,6 @@ buildBazelPackage {
     libcap
   ];
 
-  removeRulesCC = false;
-
   bazelBuildFlags = [ "-c opt" ];
   bazelTargets = [ "src:perf_to_profile" ];
 
@@ -74,7 +64,10 @@ buildBazelPackage {
     description = "Tool to convert Linux perf files to the profile.proto format used by pprof";
     homepage = "https://github.com/google/perf_data_converter";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ hzeller ];
+    maintainers = with lib.maintainers; [
+      hzeller
+      lromor
+    ];
     platforms = lib.platforms.linux;
   };
 }
