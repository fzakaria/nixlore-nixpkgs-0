From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.junit2html: 30.1.3 -> 31.1.3
Date: Sat, 16 May 2026 02:20:18 +0000
Message-ID: <520694.patch.b8b3c3ad1830@nixpkgs.nixlore.dev>
In-Reply-To: <520694@nixpkgs.nixlore.dev>
References: <520694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520694/commits/b8b3c3ad1830269ed12df341961e293d81ef38ec
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stopped publishing source distributions on PyPI starting with
31.0.1; switch to fetchFromGitLab using the upstream version tags.

The tagged GitLab source ships the test suite, so enable it via
pytestCheckHook.

Assisted-by: Claude Code (claude-opus-4-8)
---
 .../python-modules/junit2html/default.nix     | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/junit2html/default.nix b/pkgs/development/python-modules/junit2html/default.nix
index d4f179db3256..d5074293dfb6 100644
--- a/pkgs/development/python-modules/junit2html/default.nix
+++ b/pkgs/development/python-modules/junit2html/default.nix
@@ -1,35 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitLab,
   jinja2,
   setuptools,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "junit2html";
-  version = "30.1.3";
+  version = "31.1.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-1q6KpKdrZvp8XvxGCkoorlZDDgvGg/imTX8+NEOBbWs=";
+  src = fetchFromGitLab {
+    owner = "inorton";
+    repo = "junit2html";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TF+ifAFPn3PQwYQFruP++bWo6/6J8LEmDJYXDYSwcq0=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ jinja2 ];
+  dependencies = [ jinja2 ];
 
-  # Tests are not shipped with PyPi and source is not tagged
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "junit2htmlreport" ];
 
   meta = {
     description = "Generate HTML reports from Junit results";
     homepage = "https://gitlab.com/inorton/junit2html";
+    changelog = "https://gitlab.com/inorton/junit2html/-/releases/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ otavio ];
     mainProgram = "junit2html";
   };
-}
+})
