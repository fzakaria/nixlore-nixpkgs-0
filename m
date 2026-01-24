From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python3-eventlib: modernize
Date: Sat, 24 Jan 2026 02:58:45 +0000
Message-ID: <483253.patch.58a68455537e@nixpkgs.nixlore.dev>
In-Reply-To: <483253@nixpkgs.nixlore.dev>
References: <483253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483253/commits/58a68455537e77f5fc7e014c26da2b6817f06d27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python3-eventlib/default.nix              | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/python3-eventlib/default.nix b/pkgs/development/python-modules/python3-eventlib/default.nix
index e3994ff3ac35..a2e63e597ffa 100644
--- a/pkgs/development/python-modules/python3-eventlib/default.nix
+++ b/pkgs/development/python-modules/python3-eventlib/default.nix
@@ -1,31 +1,31 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
-  isPy3k,
-  zope-interface,
-  twisted,
+  fetchFromGitHub,
   greenlet,
+  setuptools,
+  twisted,
+  zope-interface,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python3-eventlib";
   version = "0.3.1";
-  format = "setuptools";
-
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-eventlib";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-jN9nn+rI4TJLrEiEIoVxQ3XnXWSws1FenGUfG3doc94=";
   };
 
-  propagatedBuildInputs = [
-    zope-interface
-    twisted
+  build-system = [ setuptools ];
+
+  dependencies = [
     greenlet
+    twisted
+    zope-interface
   ];
 
   pythonImportsCheck = [ "eventlib" ];
@@ -33,13 +33,13 @@ buildPythonPackage rec {
   meta = {
     description = "Networking library written in Python";
     homepage = "https://github.com/AGProjects/python3-eventlib";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ chanley ];
     longDescription = ''
       Eventlib is a networking library written in Python. It achieves high
       scalability by using non-blocking I/O while at the same time retaining
       high programmer usability by using coroutines to make the non-blocking io
       operations appear blocking at the source code level.
     '';
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ chanley ];
   };
-}
+})
