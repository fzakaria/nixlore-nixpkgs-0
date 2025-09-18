From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] ci.eval.compare: extract main function in cmp-stats.py
Date: Thu, 18 Sep 2025 13:40:35 +0000
Message-ID: <444030.patch.647f2050572f@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/647f2050572fd85c4fc9575ba772c66e91427f69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c2c6d9c43e4809096d5dca79cf4a8ad309cbcfe)
---
 ci/eval/compare/cmp-stats.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 73e852d82e5e..8a8546c197fb 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -139,7 +139,7 @@ def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.Data
     return df
 
 
-if __name__ == "__main__":
+def main():
     before_dir = os.environ.get("BEFORE_DIR")
     after_dir = os.environ.get("AFTER_DIR")
 
@@ -169,3 +169,7 @@ if __name__ == "__main__":
     df1 = perform_pairwise_tests(before_metrics, after_metrics)
     markdown_table = dataframe_to_markdown(df1)
     print(markdown_table)
+
+
+if __name__ == "__main__":
+    main()
