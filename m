From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] python2Packages.jinja2: drop
Date: Wed, 14 Jan 2026 08:37:40 +0000
Message-ID: <479971.patch.094256ce6efe@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/094256ce6efef11be909f8c580d5d5804ab8621a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/jinja2/default.nix        | 48 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/jinja2/default.nix

diff --git a/pkgs/development/python2-modules/jinja2/default.nix b/pkgs/development/python2-modules/jinja2/default.nix
deleted file mode 100644
index d66b6544e14e..000000000000
--- a/pkgs/development/python2-modules/jinja2/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  isPy3k,
-  fetchPypi,
-  pytest,
-  markupsafe,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "Jinja2";
-  version = "2.11.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a6d58433de0ae800347cab1fa3043cebbabe8baa9d29e668f1c768cb87a333c6";
-  };
-
-  nativeCheckInputs = [ pytest ];
-  propagatedBuildInputs = [
-    markupsafe
-    setuptools
-  ];
-
-  # Multiple tests run out of stack space on 32bit systems with python2.
-  # See https://github.com/pallets/jinja/issues/1158
-  # warnings are no longer being filtered correctly for python2
-  doCheck = !stdenv.hostPlatform.is32bit && isPy3k;
-
-  checkPhase = ''
-    pytest -v tests -W ignore::DeprecationWarning
-  '';
-
-  meta = {
-    homepage = "http://jinja.pocoo.org/";
-    description = "Stand-alone template engine";
-    license = lib.licenses.bsd3;
-    longDescription = ''
-      Jinja2 is a template engine written in pure Python. It provides a
-      Django inspired non-XML syntax but supports inline expressions and
-      an optional sandboxed environment.
-    '';
-    maintainers = with lib.maintainers; [ pierron ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 7e5846555d78..9bc34161cd6f 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -29,7 +29,7 @@ with super;
 
   importlib-metadata = callPackage ../development/python2-modules/importlib-metadata { };
 
-  jinja2 = callPackage ../development/python2-modules/jinja2 { };
+  jinja2 = disabled super.jinja2;
 
   markupsafe = callPackage ../development/python2-modules/markupsafe { };
 
