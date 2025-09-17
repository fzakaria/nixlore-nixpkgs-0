From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] ci.eval.compare: require the directories to exist (they always should)
Date: Wed, 17 Sep 2025 00:59:20 +0000
Message-ID: <443620.patch.4c7ec9bf2038@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/4c7ec9bf2038df40b1885645fa83923ba798f13a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 67f4ccf39961..0b6bbb55af90 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -152,20 +152,6 @@ def main():
     before_stats = Path(options.before)
     after_stats = Path(options.after)
 
-    # This may happen if the pull request target does not include PR#399720 yet.
-    if not before_stats.exists():
-        print(
-            "⚠️  Skipping comparison: stats directory is missing in the target commit."
-        )
-        exit(0)
-
-    # This should never happen, but we're exiting gracefully anyways
-    if not after_stats.exists():
-        print(
-            "⚠️  Skipping comparison: stats directory missing in current PR evaluation."
-        )
-        exit(0)
-
     before_metrics = load_all_metrics(before_stats)
     after_metrics = load_all_metrics(after_stats)
     df1 = perform_pairwise_tests(before_metrics, after_metrics)
