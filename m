From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaleido: enable tests on darwin
Date: Mon, 27 Oct 2025 18:27:42 +0000
Message-ID: <456269.patch.d711a0890c0a@nixpkgs.nixlore.dev>
In-Reply-To: <456269@nixpkgs.nixlore.dev>
References: <456269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456269/commits/d711a0890c0a28c27274c674c82f48c6851998b2
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These seem to pass locally, deprecation warnings notwithstanding.

I removed the `engine=` argument, because that printed a separate
deprecation warning saying no engines other than `kaleido` are supported
and the argument itself will be removed.

Related:
- #456267
- #455432
---
 .../development/python-modules/kaleido/default.nix |  2 +-
 pkgs/development/python-modules/kaleido/tests.nix  | 14 +++++++++-----
 pkgs/development/python-modules/kaleido/tests.py   |  4 ++--
 3 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index fcaf7d5adaac..a5a0617a7180 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -88,7 +88,7 @@ buildPythonPackage rec {
     ln -s ${libGL}/lib $out/${python.sitePackages}/kaleido/executable/bin/swiftshader
   '';
 
-  passthru.tests = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+  passthru.tests = {
     kaleido = callPackage ./tests.nix { };
   };
 
diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
index e09f4947a563..5ee5b14d7a34 100644
--- a/pkgs/development/python-modules/kaleido/tests.nix
+++ b/pkgs/development/python-modules/kaleido/tests.nix
@@ -1,15 +1,19 @@
 {
   runCommand,
   python,
-  plotly,
-  pandas,
   kaleido,
 }:
 
+# NOTE: This prints warnings:
+#     /nix/store/...-tests.py:11: DeprecationWarning:
+#     Support for Kaleido versions less than 1.0.0 is deprecated and will be removed after September 2025.
+#     Please upgrade Kaleido to version 1.0.0 or greater (`pip install 'kaleido>=1.0.0'` or `pip install 'plotly[kaleido]'`).
 runCommand "${kaleido.pname}-tests" {
   nativeBuildInputs = [
-    python
-    plotly
-    pandas
+    (python.withPackages (pyPkgs: [
+      pyPkgs.plotly
+      pyPkgs.pandas
+      pyPkgs.kaleido
+    ]))
   ];
 } "python3 ${./tests.py}"
diff --git a/pkgs/development/python-modules/kaleido/tests.py b/pkgs/development/python-modules/kaleido/tests.py
index 0cbcaaae60be..ad21829f14a4 100644
--- a/pkgs/development/python-modules/kaleido/tests.py
+++ b/pkgs/development/python-modules/kaleido/tests.py
@@ -4,8 +4,8 @@ import os.path
 
 out = os.environ["out"]
 if not os.path.exists(out):
-  os.makedirs(out)
+    os.makedirs(out)
 
 outfile = os.path.join(out, "figure.png")
 fig = px.scatter(px.data.iris(), x="sepal_length", y="sepal_width", color="species")
-fig.write_image(outfile, engine="kaleido")
+fig.write_image(outfile)
