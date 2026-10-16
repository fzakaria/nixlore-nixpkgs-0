From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] asciidoc: fix graphviz filter
Date: Fri, 16 Oct 2026 08:02:46 +0000
Message-ID: <574749.patch.c9fca7f573df@nixpkgs.nixlore.dev>
In-Reply-To: <574749@nixpkgs.nixlore.dev>
References: <574749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574749/commits/c9fca7f573df5dc249f87b52f23170b142d914b0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/as/asciidoc/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
index 8ceb6a06a487..498d50a9a1a8 100644
--- a/pkgs/by-name/as/asciidoc/package.nix
+++ b/pkgs/by-name/as/asciidoc/package.nix
@@ -232,12 +232,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   + (
     if enableStandardFeatures then
       ''
-        sed -e "s|dot|${graphviz}/bin/dot|g" \
-            -e "s|neato|${graphviz}/bin/neato|g" \
-            -e "s|twopi|${graphviz}/bin/twopi|g" \
-            -e "s|circo|${graphviz}/bin/circo|g" \
-            -e "s|fdp|${graphviz}/bin/fdp|g" \
-            -i "asciidoc/resources/filters/graphviz/graphviz2png.py"
+        substituteInPlace asciidoc/resources/filters/graphviz/graphviz2png.py \
+          --replace-fail '["dot", "-T?"]' '["${lib.getExe' graphviz "dot"}", "-T?"]' \
+          --replace-fail "cmd = '%s -T%s" "cmd = '${lib.getBin graphviz}/bin/%s -T%s"
 
         sed -e "s|run('latex|run('${texlive}/bin/latex|g" \
             -e "s|cmd = 'dvipng'|cmd = '${texlive}/bin/dvipng'|g" \
