From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python314: 3.14.8 -> 3.14.10
Date: Sat, 07 Nov 2026 14:47:09 +0000
Message-ID: <584522.patch.693e18db4260@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/693e18db426089def50dfe7de82975dd318f876f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.14.10/whatsnew/changelog.html

Fixes: CVE-2026-114583, CVE-2026-115557, CVE-2026-12345

(cherry picked from commit a52abe1dc98ea97036a464f5e3f9df7632b46c6b)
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
index dd984d488b00..996778acfa88 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -392,10 +392,13 @@ stdenv.mkDerivation (finalAttrs: {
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
index a0307ceea5a8..3fb6d8207251 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -79,10 +79,10 @@
       sourceVersion = {
         major = "3";
         minor = "14";
-        patch = "8";
+        patch = "10";
         suffix = "";
       };
-      hash = "sha256-wiFZBPArF1WW3Ek1FYUQT0vCA0HhxHN4smosJ0NgznM=";
+      hash = "sha256-3kFKVxGavvUnhNiZPjQdU67WNfwrBcJgfZ+YosW3IDI=";
       inherit passthruFun;
     };
 
