From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python3Packages.sphinx-autodoc-typehints: sphinx 9.0 compat
Date: Sun, 18 Jan 2026 01:17:56 +0000
Message-ID: <481193.patch.e96004bd8cf1@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/e96004bd8cf113f5d937ab7819fbf73d425bad5e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-autodoc-typehints/default.nix     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
index dd4a5debced6..2740ace1f9e1 100644
--- a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
@@ -23,6 +23,12 @@ buildPythonPackage {
     hash = "sha256-X81KPreqiUJMHi4yvtymbtw4NnVpyRaagPSz6TQXH9s=";
   };
 
+  postPatch = ''
+    # https://github.com/tox-dev/sphinx-autodoc-typehints/issues/586
+    substituteInPlace src/sphinx_autodoc_typehints/__init__.py \
+      --replace-fail "sphinx.ext.autodoc.mock" "sphinx.ext.autodoc._dynamic._mock"
+  '';
+
   pythonRelaxDeps = [ "sphinx" ];
 
   build-system = [
