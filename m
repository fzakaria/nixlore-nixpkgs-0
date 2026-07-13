From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.layoutparser: fix build failure
Date: Mon, 13 Jul 2026 14:54:41 +0000
Message-ID: <541484.patch.d019a2c089b4@nixpkgs.nixlore.dev>
In-Reply-To: <541484@nixpkgs.nixlore.dev>
References: <541484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541484/commits/d019a2c089b47ec29b589749b46f7ec15d0da1b9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/layoutparser/default.nix         |  5 +++++
 .../python-modules/layoutparser/pandas-v3.patch     | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/layoutparser/pandas-v3.patch

diff --git a/pkgs/development/python-modules/layoutparser/default.nix b/pkgs/development/python-modules/layoutparser/default.nix
index 8339c38aee19..49054b1acfaf 100644
--- a/pkgs/development/python-modules/layoutparser/default.nix
+++ b/pkgs/development/python-modules/layoutparser/default.nix
@@ -54,6 +54,11 @@ buildPythonPackage {
     hash = "sha256-qBzcIUmgnGy/Xn/B+7UrLrRhCvCkapL+ymqGS2sMVgA=";
   };
 
+  patches = [
+    # https://github.com/Layout-Parser/layout-parser/pull/230
+    ./pandas-v3.patch
+  ];
+
   propagatedBuildInputs = [
     numpy
     opencv-python
diff --git a/pkgs/development/python-modules/layoutparser/pandas-v3.patch b/pkgs/development/python-modules/layoutparser/pandas-v3.patch
new file mode 100644
index 000000000000..cd5c53178bc9
--- /dev/null
+++ b/pkgs/development/python-modules/layoutparser/pandas-v3.patch
@@ -0,0 +1,13 @@
+diff --git a/src/layoutparser/io/basic.py b/src/layoutparser/io/basic.py
+index 0b2df36..26dcccc 100644
+--- a/src/layoutparser/io/basic.py
++++ b/src/layoutparser/io/basic.py
+@@ -127,7 +127,7 @@ def load_dataframe(df: pd.DataFrame, block_type: str = None) -> Layout:
+     """
+     df = df.copy()
+     if "points" in df.columns:
+-        if df["points"].dtype == object:
++        if df["points"].dtype == object or isinstance(df["points"].dtype, pd.StringDtype):
+             df["points"] = df["points"].map(
+                 lambda x: ast.literal_eval(x) if not pd.isna(x) else x
+             )
