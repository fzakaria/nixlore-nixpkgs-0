From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] ci.eval.compare: put things with bytes together
Date: Thu, 18 Sep 2025 13:40:46 +0000
Message-ID: <444030.patch.b76a3c88b564@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/b76a3c88b56477fb30c09ae2a915495c121e19ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 210e3e115167d9876f2166a9938c0fc52d3646a7)
---
 ci/eval/compare/cmp-stats.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index f7c26ef8567d..9e41801b0698 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -83,8 +83,10 @@ def metric_sort_key(name: str) -> str:
         return (1, name)
     elif name.startswith("gc"):
         return (2, name)
-    else:
+    elif name.endswith(("bytes", "Bytes")):
         return (3, name)
+    else:
+        return (4, name)
 
 
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
