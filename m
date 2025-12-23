From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] treewide: move almost all toPythonApplication from by-name to top-level overlay to fix override interface
Date: Tue, 23 Dec 2025 17:21:31 +0000
Message-ID: <473624.patch.dbed0dd3701d@nixpkgs.nixlore.dev>
In-Reply-To: <473624@nixpkgs.nixlore.dev>
References: <473624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473624/commits/dbed0dd3701d83709a4213604e82eab49ad19a6d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/aggregate6/package.nix        |  4 --
 pkgs/by-name/at/atopile/package.nix           |  1 -
 pkgs/by-name/ba/badsecrets/package.nix        |  1 -
 pkgs/by-name/be/beets-minimal/package.nix     |  5 --
 pkgs/by-name/be/beets/package.nix             |  5 --
 pkgs/by-name/bl/ble-serial/package.nix        |  1 -
 pkgs/by-name/bu/bump-my-version/package.nix   |  1 -
 pkgs/by-name/ca/cairosvg/package.nix          |  3 -
 pkgs/by-name/ca/cardimpose/package.nix        |  1 -
 pkgs/by-name/ce/certbot/package.nix           | 14 ----
 pkgs/by-name/cl/cloudcheck/package.nix        |  1 -
 pkgs/by-name/co/colcon/package.nix            |  1 -
 pkgs/by-name/co/controku/package.nix          |  6 --
 pkgs/by-name/co/copier/package.nix            |  4 --
 pkgs/by-name/cr/crewai/package.nix            |  5 --
 pkgs/by-name/cr/crypt4gh/package.nix          |  3 -
 pkgs/by-name/cr/cryptolyzer/package.nix       |  3 -
 pkgs/by-name/cs/csaf-tool/package.nix         |  5 --
 pkgs/by-name/cy/cynthion/package.nix          |  5 --
 .../da/datamodel-code-generator/package.nix   |  1 -
 pkgs/by-name/do/docling/package.nix           |  3 -
 pkgs/by-name/ey/eyed3/package.nix             |  3 -
 pkgs/by-name/fa/fastapi-cli/package.nix       |  4 --
 pkgs/by-name/fa/fava-investor/package.nix     |  1 -
 pkgs/by-name/fa/fava/package.nix              |  1 -
 pkgs/by-name/fi/files-to-prompt/package.nix   |  3 -
 pkgs/by-name/fl/flask-unsign/package.nix      |  1 -
 pkgs/by-name/gf/gfal2-util/package.nix        |  1 -
 pkgs/by-name/gi/gitingest/package.nix         |  3 -
 pkgs/by-name/gr/granian/package.nix           |  4 --
 pkgs/by-name/ic/icdiff/package.nix            |  3 -
 pkgs/by-name/is/isort/package.nix             |  1 -
 pkgs/by-name/js/json-repair/package.nix       |  1 -
 .../ku/kubernetes-validate/package.nix        |  4 --
 pkgs/by-name/la/langgraph-cli/package.nix     |  3 -
 pkgs/by-name/la/lastversion/package.nix       |  4 --
 pkgs/by-name/li/litestar/package.nix          |  1 -
 pkgs/by-name/ma/mallard-ducktype/package.nix  |  4 --
 pkgs/by-name/ma/mat2/package.nix              |  6 --
 pkgs/by-name/mc/mcdreforged/package.nix       |  1 -
 pkgs/by-name/mi/mike/package.nix              |  1 -
 pkgs/by-name/my/myjwt/package.nix             |  1 -
 pkgs/by-name/ni/nipap/package.nix             |  5 --
 pkgs/by-name/no/nodeenv/package.nix           |  4 --
 pkgs/by-name/no/nose2pytest/package.nix       |  3 -
 pkgs/by-name/od/oddsprout/package.nix         |  5 --
 .../on/online-judge-verify-helper/package.nix |  4 --
 pkgs/by-name/ph/phart/package.nix             |  3 -
 pkgs/by-name/py/pyglossary-gui/package.nix    | 10 ---
 pkgs/by-name/py/pyglossary/package.nix        |  9 ---
 pkgs/by-name/py/pynitrokey/package.nix        |  4 --
 pkgs/by-name/rd/rdbtools/package.nix          |  1 -
 pkgs/by-name/re/rembg/package.nix             |  3 -
 pkgs/by-name/rn/rns/package.nix               |  1 -
 pkgs/by-name/ru/rucio/package.nix             |  5 --
 pkgs/by-name/sa/sarif-tools/package.nix       |  4 --
 pkgs/by-name/sb/sbom2dot/package.nix          |  7 --
 pkgs/by-name/sb/sbom4files/package.nix        |  7 --
 pkgs/by-name/sc/scspell/package.nix           |  1 -
 pkgs/by-name/sn/snappy-topology/package.nix   |  1 -
 pkgs/by-name/to/touying/package.nix           |  1 -
 pkgs/by-name/tr/trevorproxy/package.nix       |  1 -
 pkgs/by-name/uf/ufmt/package.nix              |  1 -
 pkgs/by-name/un/unicodeit/package.nix         |  5 --
 pkgs/by-name/wh/whisperx/package.nix          |  1 -
 pkgs/by-name/ya/yamlfix/package.nix           |  1 -
 pkgs/by-name/zp/zpp/package.nix               |  3 -
 pkgs/top-level/all-packages.nix               | 69 ++++++++++++++++++-
 68 files changed, 68 insertions(+), 215 deletions(-)
 delete mode 100644 pkgs/by-name/ag/aggregate6/package.nix
 delete mode 100644 pkgs/by-name/at/atopile/package.nix
 delete mode 100644 pkgs/by-name/ba/badsecrets/package.nix
 delete mode 100644 pkgs/by-name/be/beets-minimal/package.nix
 delete mode 100644 pkgs/by-name/be/beets/package.nix
 delete mode 100644 pkgs/by-name/bl/ble-serial/package.nix
 delete mode 100644 pkgs/by-name/bu/bump-my-version/package.nix
 delete mode 100644 pkgs/by-name/ca/cairosvg/package.nix
 delete mode 100644 pkgs/by-name/ca/cardimpose/package.nix
 delete mode 100644 pkgs/by-name/ce/certbot/package.nix
 delete mode 100644 pkgs/by-name/cl/cloudcheck/package.nix
 delete mode 100644 pkgs/by-name/co/colcon/package.nix
 delete mode 100644 pkgs/by-name/co/controku/package.nix
 delete mode 100644 pkgs/by-name/co/copier/package.nix
 delete mode 100644 pkgs/by-name/cr/crewai/package.nix
 delete mode 100644 pkgs/by-name/cr/crypt4gh/package.nix
 delete mode 100644 pkgs/by-name/cr/cryptolyzer/package.nix
 delete mode 100644 pkgs/by-name/cs/csaf-tool/package.nix
 delete mode 100644 pkgs/by-name/cy/cynthion/package.nix
 delete mode 100644 pkgs/by-name/da/datamodel-code-generator/package.nix
 delete mode 100644 pkgs/by-name/do/docling/package.nix
 delete mode 100644 pkgs/by-name/ey/eyed3/package.nix
 delete mode 100644 pkgs/by-name/fa/fastapi-cli/package.nix
 delete mode 100644 pkgs/by-name/fa/fava-investor/package.nix
 delete mode 100644 pkgs/by-name/fa/fava/package.nix
 delete mode 100644 pkgs/by-name/fi/files-to-prompt/package.nix
 delete mode 100644 pkgs/by-name/fl/flask-unsign/package.nix
 delete mode 100644 pkgs/by-name/gf/gfal2-util/package.nix
 delete mode 100644 pkgs/by-name/gi/gitingest/package.nix
 delete mode 100644 pkgs/by-name/gr/granian/package.nix
 delete mode 100644 pkgs/by-name/ic/icdiff/package.nix
 delete mode 100644 pkgs/by-name/is/isort/package.nix
 delete mode 100644 pkgs/by-name/js/json-repair/package.nix
 delete mode 100644 pkgs/by-name/ku/kubernetes-validate/package.nix
 delete mode 100644 pkgs/by-name/la/langgraph-cli/package.nix
 delete mode 100644 pkgs/by-name/la/lastversion/package.nix
 delete mode 100644 pkgs/by-name/li/litestar/package.nix
 delete mode 100644 pkgs/by-name/ma/mallard-ducktype/package.nix
 delete mode 100644 pkgs/by-name/ma/mat2/package.nix
 delete mode 100644 pkgs/by-name/mc/mcdreforged/package.nix
 delete mode 100644 pkgs/by-name/mi/mike/package.nix
 delete mode 100644 pkgs/by-name/my/myjwt/package.nix
 delete mode 100644 pkgs/by-name/ni/nipap/package.nix
 delete mode 100644 pkgs/by-name/no/nodeenv/package.nix
 delete mode 100644 pkgs/by-name/no/nose2pytest/package.nix
 delete mode 100644 pkgs/by-name/od/oddsprout/package.nix
 delete mode 100644 pkgs/by-name/on/online-judge-verify-helper/package.nix
 delete mode 100644 pkgs/by-name/ph/phart/package.nix
 delete mode 100644 pkgs/by-name/py/pyglossary-gui/package.nix
 delete mode 100644 pkgs/by-name/py/pyglossary/package.nix
 delete mode 100644 pkgs/by-name/py/pynitrokey/package.nix
 delete mode 100644 pkgs/by-name/rd/rdbtools/package.nix
 delete mode 100644 pkgs/by-name/re/rembg/package.nix
 delete mode 100644 pkgs/by-name/rn/rns/package.nix
 delete mode 100644 pkgs/by-name/ru/rucio/package.nix
 delete mode 100644 pkgs/by-name/sa/sarif-tools/package.nix
 delete mode 100644 pkgs/by-name/sb/sbom2dot/package.nix
 delete mode 100644 pkgs/by-name/sb/sbom4files/package.nix
 delete mode 100644 pkgs/by-name/sc/scspell/package.nix
 delete mode 100644 pkgs/by-name/sn/snappy-topology/package.nix
 delete mode 100644 pkgs/by-name/to/touying/package.nix
 delete mode 100644 pkgs/by-name/tr/trevorproxy/package.nix
 delete mode 100644 pkgs/by-name/uf/ufmt/package.nix
 delete mode 100644 pkgs/by-name/un/unicodeit/package.nix
 delete mode 100644 pkgs/by-name/wh/whisperx/package.nix
 delete mode 100644 pkgs/by-name/ya/yamlfix/package.nix
 delete mode 100644 pkgs/by-name/zp/zpp/package.nix

diff --git a/pkgs/by-name/ag/aggregate6/package.nix b/pkgs/by-name/ag/aggregate6/package.nix
deleted file mode 100644
index c9a5c83e78bf..000000000000
--- a/pkgs/by-name/ag/aggregate6/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3Packages }:
-
-with python3Packages;
-toPythonApplication aggregate6
diff --git a/pkgs/by-name/at/atopile/package.nix b/pkgs/by-name/at/atopile/package.nix
deleted file mode 100644
index 12012cdceb16..000000000000
--- a/pkgs/by-name/at/atopile/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication atopile
diff --git a/pkgs/by-name/ba/badsecrets/package.nix b/pkgs/by-name/ba/badsecrets/package.nix
deleted file mode 100644
index 796f5b107d6e..000000000000
--- a/pkgs/by-name/ba/badsecrets/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication badsecrets
diff --git a/pkgs/by-name/be/beets-minimal/package.nix b/pkgs/by-name/be/beets-minimal/package.nix
deleted file mode 100644
index de0125445743..000000000000
--- a/pkgs/by-name/be/beets-minimal/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication python3.pkgs.beets-minimal
diff --git a/pkgs/by-name/be/beets/package.nix b/pkgs/by-name/be/beets/package.nix
deleted file mode 100644
index 0d8837e0c0d8..000000000000
--- a/pkgs/by-name/be/beets/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication python3.pkgs.beets
diff --git a/pkgs/by-name/bl/ble-serial/package.nix b/pkgs/by-name/bl/ble-serial/package.nix
deleted file mode 100644
index 0cfcce951911..000000000000
--- a/pkgs/by-name/bl/ble-serial/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication ble-serial
diff --git a/pkgs/by-name/bu/bump-my-version/package.nix b/pkgs/by-name/bu/bump-my-version/package.nix
deleted file mode 100644
index 5c20bae0a3bb..000000000000
--- a/pkgs/by-name/bu/bump-my-version/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication bump-my-version
diff --git a/pkgs/by-name/ca/cairosvg/package.nix b/pkgs/by-name/ca/cairosvg/package.nix
deleted file mode 100644
index c000927312c4..000000000000
--- a/pkgs/by-name/ca/cairosvg/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.cairosvg
diff --git a/pkgs/by-name/ca/cardimpose/package.nix b/pkgs/by-name/ca/cardimpose/package.nix
deleted file mode 100644
index d5507ebe81da..000000000000
--- a/pkgs/by-name/ca/cardimpose/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.cardimpose
diff --git a/pkgs/by-name/ce/certbot/package.nix b/pkgs/by-name/ce/certbot/package.nix
deleted file mode 100644
index 5c1cf5746425..000000000000
--- a/pkgs/by-name/ce/certbot/package.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  fetchFromGitHub,
-  python3,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-    };
-  };
-in
-with python.pkgs;
-toPythonApplication certbot
diff --git a/pkgs/by-name/cl/cloudcheck/package.nix b/pkgs/by-name/cl/cloudcheck/package.nix
deleted file mode 100644
index a53e1bc85b32..000000000000
--- a/pkgs/by-name/cl/cloudcheck/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication cloudcheck
diff --git a/pkgs/by-name/co/colcon/package.nix b/pkgs/by-name/co/colcon/package.nix
deleted file mode 100644
index c88b051d468a..000000000000
--- a/pkgs/by-name/co/colcon/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication colcon
diff --git a/pkgs/by-name/co/controku/package.nix b/pkgs/by-name/co/controku/package.nix
deleted file mode 100644
index 029b4a37c61b..000000000000
--- a/pkgs/by-name/co/controku/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  python3Packages,
-}:
-
-with python3Packages;
-toPythonApplication (controku.override { buildApplication = true; })
diff --git a/pkgs/by-name/co/copier/package.nix b/pkgs/by-name/co/copier/package.nix
deleted file mode 100644
index 2c63d67dcb76..000000000000
--- a/pkgs/by-name/co/copier/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.copier
diff --git a/pkgs/by-name/cr/crewai/package.nix b/pkgs/by-name/cr/crewai/package.nix
deleted file mode 100644
index bfb1422d1782..000000000000
--- a/pkgs/by-name/cr/crewai/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.crewai
diff --git a/pkgs/by-name/cr/crypt4gh/package.nix b/pkgs/by-name/cr/crypt4gh/package.nix
deleted file mode 100644
index 49b5c19f76e9..000000000000
--- a/pkgs/by-name/cr/crypt4gh/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.crypt4gh
diff --git a/pkgs/by-name/cr/cryptolyzer/package.nix b/pkgs/by-name/cr/cryptolyzer/package.nix
deleted file mode 100644
index 3fb3be4e0a7f..000000000000
--- a/pkgs/by-name/cr/cryptolyzer/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.cryptolyzer
diff --git a/pkgs/by-name/cs/csaf-tool/package.nix b/pkgs/by-name/cs/csaf-tool/package.nix
deleted file mode 100644
index 7bf230eb5a7a..000000000000
--- a/pkgs/by-name/cs/csaf-tool/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.csaf-tool
diff --git a/pkgs/by-name/cy/cynthion/package.nix b/pkgs/by-name/cy/cynthion/package.nix
deleted file mode 100644
index 59c1005d8628..000000000000
--- a/pkgs/by-name/cy/cynthion/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication python3.pkgs.cynthion
diff --git a/pkgs/by-name/da/datamodel-code-generator/package.nix b/pkgs/by-name/da/datamodel-code-generator/package.nix
deleted file mode 100644
index 4e62cc8b2724..000000000000
--- a/pkgs/by-name/da/datamodel-code-generator/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication datamodel-code-generator
diff --git a/pkgs/by-name/do/docling/package.nix b/pkgs/by-name/do/docling/package.nix
deleted file mode 100644
index 5c655207eb95..000000000000
--- a/pkgs/by-name/do/docling/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.docling
diff --git a/pkgs/by-name/ey/eyed3/package.nix b/pkgs/by-name/ey/eyed3/package.nix
deleted file mode 100644
index 1dfb0c7b503f..000000000000
--- a/pkgs/by-name/ey/eyed3/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.eyed3
diff --git a/pkgs/by-name/fa/fastapi-cli/package.nix b/pkgs/by-name/fa/fastapi-cli/package.nix
deleted file mode 100644
index 0c274ad6f138..000000000000
--- a/pkgs/by-name/fa/fastapi-cli/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication fastapi-cli
diff --git a/pkgs/by-name/fa/fava-investor/package.nix b/pkgs/by-name/fa/fava-investor/package.nix
deleted file mode 100644
index 10f1ea23fd7c..000000000000
--- a/pkgs/by-name/fa/fava-investor/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.fava-investor
diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
deleted file mode 100644
index a7bc173cc7f5..000000000000
--- a/pkgs/by-name/fa/fava/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.fava
diff --git a/pkgs/by-name/fi/files-to-prompt/package.nix b/pkgs/by-name/fi/files-to-prompt/package.nix
deleted file mode 100644
index bba3859edb6b..000000000000
--- a/pkgs/by-name/fi/files-to-prompt/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.files-to-prompt
diff --git a/pkgs/by-name/fl/flask-unsign/package.nix b/pkgs/by-name/fl/flask-unsign/package.nix
deleted file mode 100644
index 4581ddb5244d..000000000000
--- a/pkgs/by-name/fl/flask-unsign/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication flask-unsign
diff --git a/pkgs/by-name/gf/gfal2-util/package.nix b/pkgs/by-name/gf/gfal2-util/package.nix
deleted file mode 100644
index e99adedfa760..000000000000
--- a/pkgs/by-name/gf/gfal2-util/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication gfal2-util
diff --git a/pkgs/by-name/gi/gitingest/package.nix b/pkgs/by-name/gi/gitingest/package.nix
deleted file mode 100644
index 5730bfd6d303..000000000000
--- a/pkgs/by-name/gi/gitingest/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.gitingest
diff --git a/pkgs/by-name/gr/granian/package.nix b/pkgs/by-name/gr/granian/package.nix
deleted file mode 100644
index b7ae540a4696..000000000000
--- a/pkgs/by-name/gr/granian/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.granian
diff --git a/pkgs/by-name/ic/icdiff/package.nix b/pkgs/by-name/ic/icdiff/package.nix
deleted file mode 100644
index 98144d145cd0..000000000000
--- a/pkgs/by-name/ic/icdiff/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.icdiff
diff --git a/pkgs/by-name/is/isort/package.nix b/pkgs/by-name/is/isort/package.nix
deleted file mode 100644
index 6515b6abb20e..000000000000
--- a/pkgs/by-name/is/isort/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication isort
diff --git a/pkgs/by-name/js/json-repair/package.nix b/pkgs/by-name/js/json-repair/package.nix
deleted file mode 100644
index ee22b3f3bb26..000000000000
--- a/pkgs/by-name/js/json-repair/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication json-repair
diff --git a/pkgs/by-name/ku/kubernetes-validate/package.nix b/pkgs/by-name/ku/kubernetes-validate/package.nix
deleted file mode 100644
index 39a609259a14..000000000000
--- a/pkgs/by-name/ku/kubernetes-validate/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.kubernetes-validate
diff --git a/pkgs/by-name/la/langgraph-cli/package.nix b/pkgs/by-name/la/langgraph-cli/package.nix
deleted file mode 100644
index c307b728b76d..000000000000
--- a/pkgs/by-name/la/langgraph-cli/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.langgraph-cli
diff --git a/pkgs/by-name/la/lastversion/package.nix b/pkgs/by-name/la/lastversion/package.nix
deleted file mode 100644
index a9d3aef43c5d..000000000000
--- a/pkgs/by-name/la/lastversion/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3Packages }:
-
-with python3Packages;
-toPythonApplication lastversion
diff --git a/pkgs/by-name/li/litestar/package.nix b/pkgs/by-name/li/litestar/package.nix
deleted file mode 100644
index 4f7c0e98b65d..000000000000
--- a/pkgs/by-name/li/litestar/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication litestar
diff --git a/pkgs/by-name/ma/mallard-ducktype/package.nix b/pkgs/by-name/ma/mallard-ducktype/package.nix
deleted file mode 100644
index 7a9f1f890e8f..000000000000
--- a/pkgs/by-name/ma/mallard-ducktype/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication mallard-ducktype
diff --git a/pkgs/by-name/ma/mat2/package.nix b/pkgs/by-name/ma/mat2/package.nix
deleted file mode 100644
index 25c21c612c4f..000000000000
--- a/pkgs/by-name/ma/mat2/package.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  python3Packages,
-}:
-
-with python3Packages;
-toPythonApplication mat2
diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
deleted file mode 100644
index 77c4811a8ec0..000000000000
--- a/pkgs/by-name/mc/mcdreforged/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication mcdreforged
diff --git a/pkgs/by-name/mi/mike/package.nix b/pkgs/by-name/mi/mike/package.nix
deleted file mode 100644
index 797026bcfcd4..000000000000
--- a/pkgs/by-name/mi/mike/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication mike
diff --git a/pkgs/by-name/my/myjwt/package.nix b/pkgs/by-name/my/myjwt/package.nix
deleted file mode 100644
index f9eab6df328f..000000000000
--- a/pkgs/by-name/my/myjwt/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication myjwt
diff --git a/pkgs/by-name/ni/nipap/package.nix b/pkgs/by-name/ni/nipap/package.nix
deleted file mode 100644
index ba60b802d831..000000000000
--- a/pkgs/by-name/ni/nipap/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.nipap
diff --git a/pkgs/by-name/no/nodeenv/package.nix b/pkgs/by-name/no/nodeenv/package.nix
deleted file mode 100644
index ddf3cd59ef3e..000000000000
--- a/pkgs/by-name/no/nodeenv/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.nodeenv
diff --git a/pkgs/by-name/no/nose2pytest/package.nix b/pkgs/by-name/no/nose2pytest/package.nix
deleted file mode 100644
index 74d426181c22..000000000000
--- a/pkgs/by-name/no/nose2pytest/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.nose2pytest
diff --git a/pkgs/by-name/od/oddsprout/package.nix b/pkgs/by-name/od/oddsprout/package.nix
deleted file mode 100644
index d02f1bf46af7..000000000000
--- a/pkgs/by-name/od/oddsprout/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3Packages,
-}:
-
-python3Packages.toPythonApplication python3Packages.oddsprout
diff --git a/pkgs/by-name/on/online-judge-verify-helper/package.nix b/pkgs/by-name/on/online-judge-verify-helper/package.nix
deleted file mode 100644
index f3a0b05d370d..000000000000
--- a/pkgs/by-name/on/online-judge-verify-helper/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{
-  python3Packages,
-}:
-python3Packages.toPythonApplication python3Packages.online-judge-verify-helper
diff --git a/pkgs/by-name/ph/phart/package.nix b/pkgs/by-name/ph/phart/package.nix
deleted file mode 100644
index a2ff7cd98cef..000000000000
--- a/pkgs/by-name/ph/phart/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.phart
diff --git a/pkgs/by-name/py/pyglossary-gui/package.nix b/pkgs/by-name/py/pyglossary-gui/package.nix
deleted file mode 100644
index 71b74f9cb113..000000000000
--- a/pkgs/by-name/py/pyglossary-gui/package.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication (
-  python3.pkgs.pyglossary.override {
-    enableGui = true;
-    enableCmd = true;
-  }
-)
diff --git a/pkgs/by-name/py/pyglossary/package.nix b/pkgs/by-name/py/pyglossary/package.nix
deleted file mode 100644
index 3f763dc617c0..000000000000
--- a/pkgs/by-name/py/pyglossary/package.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  python3,
-}:
-
-python3.pkgs.toPythonApplication (
-  python3.pkgs.pyglossary.override {
-    enableCmd = true;
-  }
-)
diff --git a/pkgs/by-name/py/pynitrokey/package.nix b/pkgs/by-name/py/pynitrokey/package.nix
deleted file mode 100644
index c0fb4438251f..000000000000
--- a/pkgs/by-name/py/pynitrokey/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3 }:
-
-with python3.pkgs;
-toPythonApplication pynitrokey
diff --git a/pkgs/by-name/rd/rdbtools/package.nix b/pkgs/by-name/rd/rdbtools/package.nix
deleted file mode 100644
index c79b6c060fc4..000000000000
--- a/pkgs/by-name/rd/rdbtools/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication rdbtools
diff --git a/pkgs/by-name/re/rembg/package.nix b/pkgs/by-name/re/rembg/package.nix
deleted file mode 100644
index c6cab6631a65..000000000000
--- a/pkgs/by-name/re/rembg/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication (python3Packages.rembg.override { withCli = true; })
diff --git a/pkgs/by-name/rn/rns/package.nix b/pkgs/by-name/rn/rns/package.nix
deleted file mode 100644
index 2392ffa84691..000000000000
--- a/pkgs/by-name/rn/rns/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication rns
diff --git a/pkgs/by-name/ru/rucio/package.nix b/pkgs/by-name/ru/rucio/package.nix
deleted file mode 100644
index c50e22324b5c..000000000000
--- a/pkgs/by-name/ru/rucio/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ python3Packages }:
-
-with python3Packages;
-
-toPythonApplication rucio
diff --git a/pkgs/by-name/sa/sarif-tools/package.nix b/pkgs/by-name/sa/sarif-tools/package.nix
deleted file mode 100644
index 881c2604eef9..000000000000
--- a/pkgs/by-name/sa/sarif-tools/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ python3Packages }:
-
-with python3Packages;
-toPythonApplication sarif-tools
diff --git a/pkgs/by-name/sb/sbom2dot/package.nix b/pkgs/by-name/sb/sbom2dot/package.nix
deleted file mode 100644
index f7f95abe2661..000000000000
--- a/pkgs/by-name/sb/sbom2dot/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  python3Packages,
-}:
-
-(python3Packages.toPythonApplication python3Packages.sbom2dot).overrideAttrs (previousAttrs: {
-  meta.mainProgram = "sbom2dot";
-})
diff --git a/pkgs/by-name/sb/sbom4files/package.nix b/pkgs/by-name/sb/sbom4files/package.nix
deleted file mode 100644
index e02ab1880926..000000000000
--- a/pkgs/by-name/sb/sbom4files/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  python3Packages,
-}:
-
-(python3Packages.toPythonApplication python3Packages.sbom4files).overrideAttrs (previousAttrs: {
-  meta.mainProgram = "sbom4files";
-})
diff --git a/pkgs/by-name/sc/scspell/package.nix b/pkgs/by-name/sc/scspell/package.nix
deleted file mode 100644
index 4910e200fd9a..000000000000
--- a/pkgs/by-name/sc/scspell/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication scspell
diff --git a/pkgs/by-name/sn/snappy-topology/package.nix b/pkgs/by-name/sn/snappy-topology/package.nix
deleted file mode 100644
index 7b86cbc394f1..000000000000
--- a/pkgs/by-name/sn/snappy-topology/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: python3Packages.toPythonApplication python3Packages.snappy
diff --git a/pkgs/by-name/to/touying/package.nix b/pkgs/by-name/to/touying/package.nix
deleted file mode 100644
index f11132f83bf6..000000000000
--- a/pkgs/by-name/to/touying/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication touying
diff --git a/pkgs/by-name/tr/trevorproxy/package.nix b/pkgs/by-name/tr/trevorproxy/package.nix
deleted file mode 100644
index c255035084d9..000000000000
--- a/pkgs/by-name/tr/trevorproxy/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication trevorproxy
diff --git a/pkgs/by-name/uf/ufmt/package.nix b/pkgs/by-name/uf/ufmt/package.nix
deleted file mode 100644
index 6c1728c35114..000000000000
--- a/pkgs/by-name/uf/ufmt/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication ufmt
diff --git a/pkgs/by-name/un/unicodeit/package.nix b/pkgs/by-name/un/unicodeit/package.nix
deleted file mode 100644
index c9abda9386aa..000000000000
--- a/pkgs/by-name/un/unicodeit/package.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  python3Packages,
-}:
-with python3Packages;
-toPythonApplication unicodeit
diff --git a/pkgs/by-name/wh/whisperx/package.nix b/pkgs/by-name/wh/whisperx/package.nix
deleted file mode 100644
index c5b60fb97af6..000000000000
--- a/pkgs/by-name/wh/whisperx/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication whisperx
diff --git a/pkgs/by-name/ya/yamlfix/package.nix b/pkgs/by-name/ya/yamlfix/package.nix
deleted file mode 100644
index a51f5ccde843..000000000000
--- a/pkgs/by-name/ya/yamlfix/package.nix
+++ /dev/null
@@ -1 +0,0 @@
-{ python3Packages }: with python3Packages; toPythonApplication yamlfix
diff --git a/pkgs/by-name/zp/zpp/package.nix b/pkgs/by-name/zp/zpp/package.nix
deleted file mode 100644
index abf58bc12fca..000000000000
--- a/pkgs/by-name/zp/zpp/package.nix
+++ /dev/null
@@ -1,3 +0,0 @@
-{ python3Packages }:
-
-python3Packages.toPythonApplication python3Packages.zpp
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5bab6b5062c..bc34fbc6819d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3714,7 +3714,7 @@ with pkgs;
 
   rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
 
-  rucio = callPackage ../by-name/ru/rucio/package.nix {
+  rucio = (with python312Packages; toPythonApplication rucio).override {
     # Pinned to python 3.12 while python313Packages.future does not evaluate and
     # until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
     python3Packages = python312Packages;
@@ -7945,6 +7945,73 @@ with pkgs;
   opencolorio = callPackage ../development/libraries/opencolorio { };
   opencolorio_1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
 
+  aggregate6 = with python3Packages; toPythonApplication aggregate6;
+  atopile = with python3Packages; toPythonApplication atopile;
+  badsecrets = with python3Packages; toPythonApplication badsecrets;
+  bump-my-version = with python3Packages; toPythonApplication bump-my-version;
+  beets = with python3Packages; toPythonApplication beets;
+  beets-minimal = with python3Packages; toPythonApplication beets-minimal;
+  ble-serial = with python3Packages; toPythonApplication ble-serial;
+  cardimpose = with python3Packages; toPythonApplication cardimpose;
+  cairosvg = with python3Packages; toPythonApplication cairosvg;
+  certbot = with python3Packages; toPythonApplication certbot;
+  cloudcheck = with python3Packages; toPythonApplication cloudcheck;
+  colcon = with python3Packages; toPythonApplication colcon;
+  controku = with python3Packages; toPythonApplication (controku.override { buildApplication = true; });
+  copier = with python3Packages; toPythonApplication python3Packages.copier;
+  crewai = with python3Packages; toPythonApplication crewai;
+  crypt4gh = with python3Packages; toPythonApplication crypt4gh;
+  cryptolyzer = with python3Packages; toPythonApplication cryptolyzer;
+  csaf-tool = with python3Packages; toPythonApplication csaf-tool;
+  cynthion = with python3Packages; toPythonApplication cynthion;
+  datamodel-code-generator = with python3Packages; toPythonApplication datamodel-code-generator;
+  docling = with python3Packages; toPythonApplication docling;
+  eyed3 = with python3Packages; toPythonApplication eyed3;
+  fava = with python3Packages; toPythonApplication fava;
+  fastapi-cli = with python3Packages; toPythonApplication fastapi-cli;
+  fava-investor = with python3Packages; toPythonApplication fava-investor;
+  files-to-prompt = with python3Packages; toPythonApplication files-to-prompt;
+  flask-unsign = with python3Packages; toPythonApplication flask-unsign;
+  gfal2-util = with python3Packages; toPythonApplication gfal2-util;
+  gitingest = with python3Packages; toPythonApplication gitingest;
+  granian = with python3Packages; toPythonApplication granian;
+  icdiff = with python3Packages; toPythonApplication icdiff;
+  isort = with python3Packages; toPythonApplication isort;
+  json-repair = with python3Packages; toPythonApplication json-repair;
+  kubernetes-validate = with python3Packages; toPythonApplication kubernetes-validate;
+  langgraph-cli = with python3Packages; toPythonApplication langgraph-cli;
+  lastversion = with python3Packages; toPythonApplication lastversion;
+  litestar = with python3Packages; toPythonApplication litestar;
+  mallard-ducktype = with python3Packages; toPythonApplication mallard-ducktype;
+  mat2 = with python3Packages; toPythonApplication mat2;
+  mcdreforged = with python3Packages; toPythonApplication mcdreforged;
+  mike = with python3Packages; toPythonApplication mike;
+  myjwt = with python3Packages; toPythonApplication myjwt;
+  nipap = with python3Packages; toPythonApplication nipap;
+  nodeenv = with python3Packages; toPythonApplication nodeenv;
+  nose2pytest = with python3Packages; toPythonApplication nose2pytest;
+  oddsprout = with python3Packages; toPythonApplication oddsprout;
+  online-judge-verify-helper = with python3Packages; toPythonApplication online-judge-verify-helper;
+  phart = with python3Packages; toPythonApplication phart;
+  pyglossary = with python3Packages; toPythonApplication (pyglossary.override { enableCmd = true; });
+  pyglossary-gui = with python3Packages; toPythonApplication (pyglossary.override { enableGui = true; enableCmd = true; });
+  pynitrokey = with python3Packages; toPythonApplication pynitrokey;
+  rdbtools = with python3Packages; toPythonApplication rdbtools;
+  rembg = with python3Packages; toPythonApplication (rembg.override { withCli = true; });
+  rns = with python3Packages; toPythonApplication rns;
+  sarif-tools = with python3Packages; toPythonApplication sarif-tools;
+  sbom2dot = with python3Packages; toPythonApplication sbom2dot;
+  sbom4files = with python3Packages; toPythonApplication sbom4files;
+  scspell = with python3Packages; toPythonApplication scspell;
+  snappy-topology = with python3Packages; toPythonApplication snappy;
+  touying = with python3Packages; toPythonApplication touying;
+  trevorproxy = with python3Packages; toPythonApplication trevorproxy;
+  unicodeit = with python3Packages; toPythonApplication unicodeit;
+  ufmt = with python3Packages; toPythonApplication ufmt;
+  whisperx = with python3Packages; toPythonApplication whisperx;
+  zpp = with python3Packages; toPythonApplication zpp;
+  yamlfix = with python3Packages; toPythonApplication yamlfix;
+
   openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
