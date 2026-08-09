From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fava: 1.30.14 -> 1.30.15
Date: Sun, 09 Aug 2026 22:20:08 +0000
Message-ID: <550920.patch.caf3a5f10e28@nixpkgs.nixlore.dev>
In-Reply-To: <550920@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920/commits/caf3a5f10e28b1b6cb967bd1dfb7dcfdbda57129
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fava/default.nix            | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index adf9109cf305..834630c308bb 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -12,33 +12,34 @@
   click,
   flask,
   flask-babel,
+  hatch-vcs,
+  hatchling,
   jinja2,
-  markdown2,
+  markdown-it-py,
   nodejs,
   npmHooks,
   ply,
   pytestCheckHook,
-  setuptools-scm,
   simplejson,
   watchfiles,
   werkzeug,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "fava";
-  version = "1.30.14";
+  version = "1.30.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "fava";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-whfFXZjhZl69cUie/7xFLcsvqUmpDRHVAO56HEsz0HE=";
+    hash = "sha256-bU51m9B15rSdyacMbnHiOvTqJxYHGsYSJMWrEUpeP4g=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
     src = "${finalAttrs.src}/${finalAttrs.npmRoot}";
-    hash = "sha256-FFqBomnTbiJLaxMtEKPkb4/ASFbtcF6lR/MbcK+MiaQ=";
+    hash = "sha256-b/zldJ9qDC5D0vQeh76vMZyraXJJXrgCPdurKXXr5d8=";
   };
 
   npmRoot = "frontend";
@@ -48,7 +49,10 @@ buildPythonPackage (finalAttrs: {
       --replace-fail '"fava"' '"${placeholder "out"}/bin/fava"'
   '';
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   dependencies = [
     babel
@@ -60,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     flask
     flask-babel
     jinja2
-    markdown2
+    markdown-it-py
     ply
     simplejson
     werkzeug
