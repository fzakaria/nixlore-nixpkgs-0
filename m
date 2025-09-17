From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] ci.eval.compare: use argument parsing instead of environment variables to pass before/after to cmp-stats.py
Date: Wed, 17 Sep 2025 00:59:19 +0000
Message-ID: <443620.patch.241bb94b642a@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/241bb94b642afc4f4f2bbbb2ee5602c0f63df0c9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 16 +++++++++-------
 ci/eval/compare/default.nix  |  6 +-----
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 8a8546c197fb..67f4ccf39961 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -1,3 +1,4 @@
+import argparse
 import json
 import numpy as np
 import os
@@ -140,15 +141,16 @@ def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.Data
 
 
 def main():
-    before_dir = os.environ.get("BEFORE_DIR")
-    after_dir = os.environ.get("AFTER_DIR")
+    parser = argparse.ArgumentParser(
+        description="Performance comparison of Nix evaluation statistics"
+    )
+    parser.add_argument("before", help="directory containing baseline (data before)")
+    parser.add_argument("after", help="directory containing comparison (data after)")
 
-    if not before_dir or not after_dir:
-        print("Error: Environment variables 'BEFORE_DIR' and 'AFTER_DIR' must be set.")
-        exit(1)
+    options = parser.parse_args()
 
-    before_stats = Path(before_dir) / "stats"
-    after_stats = Path(after_dir) / "stats"
+    before_stats = Path(options.before)
+    after_stats = Path(options.after)
 
     # This may happen if the pull request target does not include PR#399720 yet.
     if not before_stats.exists():
diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 55aa7349f34b..b0b56cce570a 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -182,10 +182,6 @@ runCommand "compare"
     ];
     maintainers = builtins.toJSON maintainers;
     passAsFile = [ "maintainers" ];
-    env = {
-      BEFORE_DIR = "${combined}/before";
-      AFTER_DIR = "${combined}/after";
-    };
   }
   ''
     mkdir $out
@@ -212,7 +208,7 @@ runCommand "compare"
         echo
       } >> $out/step-summary.md
 
-      cmp-stats >> $out/step-summary.md
+      cmp-stats ${combined}/before/stats ${combined}/after/stats >> $out/step-summary.md
 
     else
       # Package chunks are the same in both revisions
