From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/55] drop! python3Packages.boto: remove dependency on nose and disable tests
Date: Tue, 22 Jul 2025 00:26:42 +0000
Message-ID: <427277.patch.b5effbbb2dea@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/b5effbbb2deadc06f2d235641b2d2e27fa3c2303
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index a3f005cf206e..27c36c908c0d 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -4,8 +4,8 @@
   fetchPypi,
   python,
   pythonAtLeast,
-  nose,
-  mock,
+  # nose,
+  # mock,
   requests,
   httpretty,
 }:
@@ -37,13 +37,16 @@ buildPythonPackage rec {
     substituteInPlace boto/mws/connection.py --replace 'import collections' 'import collections.abc as collections'
   '';
 
+  # Depends on nose testing framework, which is obsolete and removed
+  doCheck = false;
+
   checkPhase = ''
     ${python.interpreter} tests/test.py default
   '';
 
   nativeCheckInputs = [
-    nose
-    mock
+    # nose
+    # mock
   ];
   propagatedBuildInputs = [
     requests
