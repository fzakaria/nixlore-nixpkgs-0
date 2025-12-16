From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.itables: use optional-dependencies
Date: Tue, 16 Dec 2025 20:51:18 +0000
Message-ID: <471456.patch.6b77894026be@nixpkgs.nixlore.dev>
In-Reply-To: <471456@nixpkgs.nixlore.dev>
References: <471456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471456/commits/6b77894026bee757695159982a53ad608058395f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream dropped its unconditional dependencies on ipython, numpy and
pandas. See https://github.com/mwouts/itables/issues/457
---
 .../python-modules/itables/default.nix        | 54 ++++++++++++++++---
 1 file changed, 48 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/itables/default.nix b/pkgs/development/python-modules/itables/default.nix
index 88914dd71cb0..c13f8bf76de9 100644
--- a/pkgs/development/python-modules/itables/default.nix
+++ b/pkgs/development/python-modules/itables/default.nix
@@ -14,10 +14,19 @@
   # nativeBuildInputs
   nodejs,
 
-  # dependencies
+  # optional-dependencies
   ipython,
   numpy,
   pandas,
+  polars,
+  narwhals,
+  matplotlib,
+  anywidget,
+  traitlets,
+  streamlit,
+  marimo,
+  pyarrow,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -47,11 +56,44 @@ buildPythonPackage rec {
     nodejs
   ];
 
-  dependencies = [
-    ipython
-    numpy
-    pandas
-  ];
+  # shiny and modin omitted due to missing deps
+  optional-dependencies = {
+    all = [
+      pandas
+      polars
+      narwhals
+      matplotlib
+      ipython
+      anywidget
+      traitlets
+      dash
+      streamlit
+      marimo
+      pyarrow
+    ];
+    pandas = [ pandas ];
+    polars = [ polars ];
+    narwhals = [ narwhals ];
+    style = [
+      pandas
+      matplotlib
+    ];
+    notebook = [ ipython ];
+    widget = [
+      anywidget
+      traitlets
+    ];
+    dash = [
+      dash
+      typing-extensions
+    ];
+    streamlit = [ streamlit ];
+    marimo = [ marimo ];
+    other_dataframes = [
+      narwhals
+      pyarrow
+    ];
+  };
 
   # no tests in pypi tarball
   doCheck = false;
