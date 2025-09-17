From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] ci.eval.compare: put things with bytes together
Date: Wed, 17 Sep 2025 00:59:29 +0000
Message-ID: <443620.patch.210e3e115167@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/210e3e115167d9876f2166a9938c0fc52d3646a7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 5bb54fea51c4..7afb3a0bec1e 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -84,8 +84,10 @@ def metric_sort_key(name: str) -> str:
         return (1, name)
     elif name.startswith("gc"):
         return (2, name)
-    else:
+    elif name.endswith(("bytes", "Bytes")):
         return (3, name)
+    else:
+        return (4, name)
 
 
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
