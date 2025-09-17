From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] ci.eval.compare: turn warnings into errors
Date: Wed, 17 Sep 2025 00:59:21 +0000
Message-ID: <443620.patch.f8210561f3d3@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/f8210561f3d3a8d5a90fe6527cdbef6baa1091e1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps detect my math errors
---
 ci/eval/compare/cmp-stats.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 0b6bbb55af90..8d256d10eb9c 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -3,6 +3,7 @@ import json
 import numpy as np
 import os
 import pandas as pd
+import warnings
 
 from pathlib import Path
 from scipy.stats import ttest_rel
@@ -149,6 +150,9 @@ def main():
 
     options = parser.parse_args()
 
+    # Turn warnings into errors
+    warnings.simplefilter("error")
+
     before_stats = Path(options.before)
     after_stats = Path(options.after)
 
