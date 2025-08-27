From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: add a shebang to the stats comparison script
Date: Wed, 27 Aug 2025 22:43:50 +0000
Message-ID: <437697.patch.5071f05fcaef@nixpkgs.nixlore.dev>
In-Reply-To: <437697@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697/commits/5071f05fcaef830dd29949db6b013a9ca9ff5ee5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't for CI, just for humans.
---
 ci/eval/compare/cmp-stats.py | 3 +++
 1 file changed, 3 insertions(+)
 mode change 100644 => 100755 ci/eval/compare/cmp-stats.py

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
old mode 100644
new mode 100755
index 0ef9c773163a..0e9420e00fb7
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -1,3 +1,6 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i "python3 -I" -p "python3.withPackages(ps: with ps; [ numpy pandas scipy ])"
+
 import json
 import os
 from scipy.stats import ttest_rel
