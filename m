From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311: 3.11.17 -> 3.11.18
Date: Wed, 28 Oct 2026 18:09:51 +0000
Message-ID: <580173.patch.d8c52fbd5621@nixpkgs.nixlore.dev>
In-Reply-To: <580173@nixpkgs.nixlore.dev>
References: <580173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580173/commits/d8c52fbd5621c7277d5ce1a4991059038c48ed97
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.11.18/whatsnew/changelog.html

fixes CVE 2026-114583 and CVE 2026-115557
---
 .../python/cpython/mimetypes.patch            | 40 +++++++++----------
 .../interpreters/python/default.nix           |  4 +-
 2 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/mimetypes.patch b/pkgs/development/interpreters/python/cpython/mimetypes.patch
index 4ea700a1f2a7..138e7796fe76 100644
--- a/pkgs/development/interpreters/python/cpython/mimetypes.patch
+++ b/pkgs/development/interpreters/python/cpython/mimetypes.patch
@@ -1,23 +1,21 @@
-diff --git i/Lib/mimetypes.py w/Lib/mimetypes.py
-index f3343c8..ab5b886 100644
---- i/Lib/mimetypes.py
-+++ w/Lib/mimetypes.py
-@@ -40,16 +40,8 @@
- ]
- 
- knownfiles = [
--    "/etc/mime.types",
--    "/etc/httpd/mime.types",                    # Mac OS X
--    "/etc/httpd/conf/mime.types",               # Apache
--    "/etc/apache/mime.types",                   # Apache 1
--    "/etc/apache2/mime.types",                  # Apache 2
--    "/usr/local/etc/httpd/conf/mime.types",
--    "/usr/local/lib/netscape/mime.types",
--    "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
--    "/usr/local/etc/mime.types",                # Apache 1.3
--    ]
-+    "@mime-types@/etc/mime.types",
-+]
+diff --git a/Lib/mimetypes.py b/Lib/mimetypes.py
+index 561b99a92c8..2451c13a635 100644
+--- a/Lib/mimetypes.py
++++ b/Lib/mimetypes.py
+@@ -49,15 +49,7 @@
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
++        "@mime-types@/etc/mime.types",
+         ]
  
  inited = False
- _db = None
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 25c27319dc4c..bade793efdf5 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -35,10 +35,10 @@
       sourceVersion = {
         major = "3";
         minor = "11";
-        patch = "17";
+        patch = "18";
         suffix = "";
       };
-      hash = "sha256-v7dK05764nzaUQ8TSrQI4A+ZksVoUc/Asc21ZG2hFZk==";
+      hash = "sha256-kSDgplOGj242mNNs3ZnlpYkD7JRp5EjyHZj3sW2PopA=";
       inherit passthruFun;
     };
 
