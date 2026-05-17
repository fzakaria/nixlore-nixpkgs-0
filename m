From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.pylama: pin to setuptools_80
Date: Sun, 17 May 2026 21:11:02 +0000
Message-ID: <521373.patch.8ea0b4f2556c@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/8ea0b4f2556c15e9736c87e5bb9862f161986b4b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylama/default.nix         |  4 +--
 .../python-ldap/python-3.14.patch             | 29 -------------------
 2 files changed, 2 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-ldap/python-3.14.patch

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index ed1a787eb7a1..5349ee627470 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -11,7 +11,7 @@
   pydocstyle,
   pyflakes,
   vulture,
-  setuptools,
+  setuptools_80,
   pylint,
   pytestCheckHook,
 }:
@@ -43,7 +43,7 @@ let
       pycodestyle
       pydocstyle
       pyflakes
-      setuptools
+      setuptools_80
       vulture
     ];
 
diff --git a/pkgs/development/python-modules/python-ldap/python-3.14.patch b/pkgs/development/python-modules/python-ldap/python-3.14.patch
deleted file mode 100644
index 831296d2607e..000000000000
--- a/pkgs/development/python-modules/python-ldap/python-3.14.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From c6bb3ea9d16f0e088151b87c7ff8184272aa0714 Mon Sep 17 00:00:00 2001
-From: Iwan <iwanb@users.noreply.github.com>
-Date: Sat, 17 Jan 2026 15:26:55 +0100
-Subject: [PATCH] Explicitly close url file to avoid ResourceWarning in Python
- 3.14
-
----
- Lib/ldap/schema/subentry.py | 8 ++++----
- 1 file changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/Lib/ldap/schema/subentry.py b/Lib/ldap/schema/subentry.py
-index b83d819b..3f73df71 100644
---- a/Lib/ldap/schema/subentry.py
-+++ b/Lib/ldap/schema/subentry.py
-@@ -476,10 +476,10 @@ def urlfetch(uri,trace_level=0):
-     l.unbind_s()
-     del l
-   else:
--    ldif_file = urlopen(uri)
--    ldif_parser = ldif.LDIFRecordList(ldif_file,max_entries=1)
--    ldif_parser.parse()
--    subschemasubentry_dn,s_temp = ldif_parser.all_records[0]
-+    with urlopen(uri) as ldif_file:
-+      ldif_parser = ldif.LDIFRecordList(ldif_file,max_entries=1)
-+      ldif_parser.parse()
-+      subschemasubentry_dn,s_temp = ldif_parser.all_records[0]
-   # Work-around for mixed-cased attribute names
-   subschemasubentry_entry = ldap.cidict.cidict()
-   s_temp = s_temp or {}
