From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python314: 3.14.8 -> 3.14.10
Date: Wed, 28 Oct 2026 12:10:53 +0000
Message-ID: <580027.patch.a52abe1dc98e@nixpkgs.nixlore.dev>
In-Reply-To: <580027@nixpkgs.nixlore.dev>
References: <580027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580027/commits/a52abe1dc98ea97036a464f5e3f9df7632b46c6b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.14.10/whatsnew/changelog.html

Fixes: CVE-2026-114583, CVE-2026-115557, CVE-2026-12345
---
 .../python/cpython/3.14/mimetypes.patch       | 21 +++++++++++++++++++
 .../interpreters/python/cpython/default.nix   |  5 ++++-
 .../interpreters/python/default.nix           |  4 ++--
 3 files changed, 27 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch

diff --git a/pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch b/pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch
new file mode 100644
index 000000000000..f7531a9883cb
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch
@@ -0,0 +1,21 @@
+diff --git a/Lib/mimetypes.py b/Lib/mimetypes.py
+index ba942c6..ec82ef0 100644
+--- a/Lib/mimetypes.py
++++ b/Lib/mimetypes.py
+@@ -49,15 +49,7 @@ if sys.platform == "win32":
+     knownfiles = []
+ else:
+     knownfiles = [
+-        "/etc/mime.types",
+-        "/etc/httpd/mime.types",                    # Mac OS X
+-        "/etc/httpd/conf/mime.types",               # Apache
+-        "/etc/apache/mime.types",                   # Apache 1
+-        "/etc/apache2/mime.types",                  # Apache 2
+-        "/usr/local/etc/httpd/conf/mime.types",
+-        "/usr/local/lib/netscape/mime.types",
+-        "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
+-        "/usr/local/etc/mime.types",                # Apache 1.3
++        "@mime-types@/etc/mime.types"
+         ]
+ 
+ inited = False
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..66cb24423717 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -395,10 +395,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (pythonAtLeast "3.13") [
     ./3.13/virtualenv-permissions.patch
   ]
-  ++ optionals mimetypesSupport [
+  ++ optionals (mimetypesSupport && (pythonOlder "3.14" || pythonAtLeast "3.15")) [
     # Make the mimetypes module refer to the right file
     ./mimetypes.patch
   ]
+  ++ optionals (mimetypesSupport && pythonAtLeast "3.14" && pythonOlder "3.15") [
+    ./3.14/mimetypes.patch
+  ]
   ++ optionals (hasDistutilsCxxPatch && pythonOlder "3.12") [
     # Fix for http://bugs.python.org/issue1222585
     # Upstream distutils is calling C compiler to compile C++ code, which
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 96296c58a8b1..e96f7e912133 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "14";
-          patch = "8";
+          patch = "10";
           suffix = "";
         };
-        hash = "sha256-wiFZBPArF1WW3Ek1FYUQT0vCA0HhxHN4smosJ0NgznM=";
+        hash = "sha256-3kFKVxGavvUnhNiZPjQdU67WNfwrBcJgfZ+YosW3IDI=";
       };
     };
 
