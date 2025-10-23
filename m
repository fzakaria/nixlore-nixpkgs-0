From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Thu, 23 Oct 2025 08:26:54 +0000
Message-ID: <454818.patch.1e0ac8029951@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818/commits/1e0ac8029951727ef44ce6e0b2d4f17d4ed0bcd2
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was introduced in #339136, which attracted quite a bit of
conversation. I don't have the energy to go through the conversations
but it looks like some low-hanging fruit got overlooked. This package
depends on `sbcl` (!!) in order to get `fontconfig` files for `dejavu`
(!!!), which is ... already in the default `pkgs.fontconfig` config
files.

Also there was a bunch of crap in the `buildInputs` that wasn't needed
(like `bash` and packages which are interpolated in the `postInstall`).
I suspect that the `postInstall` is still pretty busted but this should
at least get `sbcl` out of my closure.
---
 .../python-modules/kaleido/default.nix        | 28 ++-----------------
 .../python-modules/kaleido/tests.nix          | 14 ++++++----
 .../python-modules/kaleido/tests.py           |  4 +--
 3 files changed, 13 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index a155dd55bf2b..3f0dac7e2fd1 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -6,16 +6,12 @@
   callPackage,
   fetchurl,
   autoPatchelfHook,
-  bash,
-  dejavu_fonts,
   expat,
   fontconfig,
-  lato,
   libGL,
   makeWrapper,
   nspr,
   nss,
-  sbclPackages,
   sqlite,
 }:
 
@@ -50,18 +46,6 @@ buildPythonPackage rec {
   nativeBuildInputs = (lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]) ++ [
     makeWrapper
   ];
-  buildInputs = [
-    bash
-    dejavu_fonts
-    expat
-    fontconfig
-    lato
-    libGL
-    nspr
-    nss
-    sbclPackages.cl-dejavu
-    sqlite
-  ];
 
   pythonImportsCheck = [ "kaleido" ];
 
@@ -82,15 +66,7 @@ buildPythonPackage rec {
     rm -rf $out/${python.sitePackages}/kaleido/executable/etc/fonts
     mkdir -p $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d
     ln -s ${fontconfig.out}/etc/fonts/fonts.conf $out/${python.sitePackages}/kaleido/executable/etc/fonts/
-    ls -s ${fontconfig.out}/etc/fonts/conf.d/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
-    ln -s ${sbclPackages.cl-dejavu}/dejavu-fonts-ttf-2.37/fontconfig/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
-
-    # Replace bundled fonts with nixpkgs-packaged fonts
-    # Currently this causes an issue where the fonts aren't found. I'm not sure why, so I'm leaving this commented out for now.
-    #rm -rf $out/${python.sitePackages}/kaleido/executable/xdg/fonts
-    #mkdir -p $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/dejavu $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/lato
-    #ln -s ${dejavu_fonts}/share/fonts/truetype/* $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/dejavu/
-    #ln -s ${lato}/share/fonts/lato/* $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/lato/
+    ln -s ${fontconfig.out}/etc/fonts/conf.d/* $out/${python.sitePackages}/kaleido/executable/etc/fonts/conf.d/
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     # Replace bundled swiftshader with libGL
@@ -98,7 +74,7 @@ buildPythonPackage rec {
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
