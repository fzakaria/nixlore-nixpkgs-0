From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] python3Packages.ipytablewidgets: 0.3.2 -> 0.3.4
Date: Fri, 19 Jun 2026 02:57:03 +0000
Message-ID: <533165.patch.328586943cc9@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/328586943cc974cbcef450e4a536d0dd95e8f7b7
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ipytablewidgets/default.nix               | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/ipytablewidgets/default.nix b/pkgs/development/python-modules/ipytablewidgets/default.nix
index 477b16d075ac..99d36b764805 100644
--- a/pkgs/development/python-modules/ipytablewidgets/default.nix
+++ b/pkgs/development/python-modules/ipytablewidgets/default.nix
@@ -2,34 +2,41 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pytestCheckHook,
-  ipywidgets,
+
+  # build-system
   jupyter-packaging,
   jupyterlab,
+  setuptools,
+
+  # dependencies
+  ipywidgets,
   lz4,
   numpy,
   pandas,
-  setuptools,
   traitlets,
+
+  # tests
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ipytablewidgets";
-  version = "0.3.2";
+  version = "0.3.4";
   pyproject = true;
+  __structuredAttrs = true;
 
+  # The GitHub tarball does not ship the pre-built labextension assets, which
+  # `jupyter_packaging` requires at build time. Only the sdist does.
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-CGkb//mLUmkyv+hmVJX5+04JGCfw+TtfBxMTXW0bhsw=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ni4933km+meObT131hsPWBckhBwjZBbQVG0iepNxjRk=";
   };
 
-  # Opened https://github.com/progressivis/ipytablewidgets/issues/3 to ask if
-  # jupyterlab can be updated upstream. (From commits, it looks like it was
-  # set to this version on purpose.) In the meantime, the build still works.
-  #
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'jupyterlab>=3.0.0,<3.7' 'jupyterlab>=3.0.0'
+      --replace-fail \
+        "setuptools>=40.8.0,<80" \
+        "setuptools"
   '';
 
   build-system = [
@@ -56,4 +63,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ natsukium ];
   };
-}
+})
