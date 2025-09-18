From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] ci.eval.compare: put things with counts together
Date: Thu, 18 Sep 2025 13:40:47 +0000
Message-ID: <444030.patch.0bd4b9198ea4@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/0bd4b9198ea49a31dbc1dbdd303a09eb107bf719
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2817f796492587b12f63cf0a7ffb231b9937cb15)
---
 ci/eval/compare/cmp-stats.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 9e41801b0698..03ecc5dae981 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -85,8 +85,10 @@ def metric_sort_key(name: str) -> str:
         return (2, name)
     elif name.endswith(("bytes", "Bytes")):
         return (3, name)
-    else:
+    elif name.startswith("nr") or name.endswith("number"):
         return (4, name)
+    else:
+        return (5, name)
 
 
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
