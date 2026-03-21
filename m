From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.python-ldap: fix build
Date: Sat, 21 Mar 2026 11:49:54 +0000
Message-ID: <501919.patch.2df10041fce3@nixpkgs.nixlore.dev>
In-Reply-To: <501919@nixpkgs.nixlore.dev>
References: <501919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501919/commits/2df10041fce3d9de6141adbfd997c80ffbe8c7e9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR: https://github.com/python-ldap/python-ldap/pull/605
---
 .../python-modules/python-ldap/default.nix    |  5 ++++
 .../python-ldap/python-3.14.patch             | 29 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-ldap/python-3.14.patch

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index b1dc6f1e6838..26cba5d602e9 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -31,6 +31,11 @@ buildPythonPackage rec {
     hash = "sha256-olRu5HacRKaAcNbQczA+UCbDxhySUOO7qH0KdWlSbT0=";
   };
 
+  patches = [
+    # https://github.com/python-ldap/python-ldap/pull/605
+    ./python-3.14.patch
+  ];
+
   postPatch = ''
     # unused in 3.4.5; https://github.com/python-ldap/python-ldap/pull/597
     sed -i "/setuptools-scm/d" pyproject.toml
diff --git a/pkgs/development/python-modules/python-ldap/python-3.14.patch b/pkgs/development/python-modules/python-ldap/python-3.14.patch
new file mode 100644
index 000000000000..831296d2607e
--- /dev/null
+++ b/pkgs/development/python-modules/python-ldap/python-3.14.patch
@@ -0,0 +1,29 @@
+From c6bb3ea9d16f0e088151b87c7ff8184272aa0714 Mon Sep 17 00:00:00 2001
+From: Iwan <iwanb@users.noreply.github.com>
+Date: Sat, 17 Jan 2026 15:26:55 +0100
+Subject: [PATCH] Explicitly close url file to avoid ResourceWarning in Python
+ 3.14
+
+---
+ Lib/ldap/schema/subentry.py | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/Lib/ldap/schema/subentry.py b/Lib/ldap/schema/subentry.py
+index b83d819b..3f73df71 100644
+--- a/Lib/ldap/schema/subentry.py
++++ b/Lib/ldap/schema/subentry.py
+@@ -476,10 +476,10 @@ def urlfetch(uri,trace_level=0):
+     l.unbind_s()
+     del l
+   else:
+-    ldif_file = urlopen(uri)
+-    ldif_parser = ldif.LDIFRecordList(ldif_file,max_entries=1)
+-    ldif_parser.parse()
+-    subschemasubentry_dn,s_temp = ldif_parser.all_records[0]
++    with urlopen(uri) as ldif_file:
++      ldif_parser = ldif.LDIFRecordList(ldif_file,max_entries=1)
++      ldif_parser.parse()
++      subschemasubentry_dn,s_temp = ldif_parser.all_records[0]
+   # Work-around for mixed-cased attribute names
+   subschemasubentry_entry = ldap.cidict.cidict()
+   s_temp = s_temp or {}
