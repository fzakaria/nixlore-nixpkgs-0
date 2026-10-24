From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.repoze-who: 3.1.0 -> 3.2.0
Date: Sat, 24 Oct 2026 21:31:21 +0000
Message-ID: <578508.patch.46f81dcca4d4@nixpkgs.nixlore.dev>
In-Reply-To: <578508@nixpkgs.nixlore.dev>
References: <578508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578508/commits/46f81dcca4d42592b803150639a058f2e56a09a0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build: repoze/__init__.py used pkg_resources, which
setuptools 83 no longer provides. 3.2.0 removes pkg_resources usage and
switches to native namespace packages. The htpasswd tests pass now, so
stop removing them.

Changelog: https://github.com/repoze/repoze.who/blob/3.2.0/CHANGES.rst

Assisted-by: claude-opus-5-5
---
 pkgs/development/python-modules/repoze-who/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/repoze-who/default.nix b/pkgs/development/python-modules/repoze-who/default.nix
index a38c8523f0d5..52c281b6d22d 100644
--- a/pkgs/development/python-modules/repoze-who/default.nix
+++ b/pkgs/development/python-modules/repoze-who/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "repoze-who";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "repoze";
     repo = "repoze.who";
     tag = version;
-    hash = "sha256-vc4McZ0Mve2F/KjT/63NZwy5wl11WG2G/w5sUI71NWg=";
+    hash = "sha256-/Z+jbytIL5zZhNJ3B7HC9lDkK8pDwXu+gjxHPdnm890=";
   };
 
   build-system = [ setuptools ];
@@ -29,12 +29,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # skip failing test
-  # OSError: [Errno 22] Invalid argument
-  preCheck = ''
-    rm repoze/who/plugins/tests/test_htpasswd.py
-  '';
-
   pythonImportsCheck = [ "repoze.who" ];
 
   pythonNamespaces = [
