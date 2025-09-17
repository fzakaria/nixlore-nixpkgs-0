From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] ci.eval.compare: put things with counts together
Date: Wed, 17 Sep 2025 00:59:30 +0000
Message-ID: <443620.patch.2817f7964925@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/2817f796492587b12f63cf0a7ffb231b9937cb15
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 7afb3a0bec1e..68ebd2d0236e 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -86,8 +86,10 @@ def metric_sort_key(name: str) -> str:
         return (2, name)
     elif name.endswith(("bytes", "Bytes")):
         return (3, name)
-    else:
+    elif name.startswith("nr") or name.endswith("number"):
         return (4, name)
+    else:
+        return (5, name)
 
 
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
