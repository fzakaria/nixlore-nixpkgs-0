From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: fetch patch fixing CVE-2025-12863 in xmlSetTreeDoc
Date: Tue, 18 Nov 2025 22:23:21 +0000
Message-ID: <463018.patch.836c0c5fbf06@nixpkgs.nixlore.dev>
In-Reply-To: <463018@nixpkgs.nixlore.dev>
References: <463018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463018/commits/836c0c5fbf063543c866f5c3f022bc372a18dab7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch source: https://gitlab.gnome.org/GNOME/libxml2/-/merge_requests/349

Debian already uses this patch despite it not being merged upstream yet [1].
We should too.

Fixes CVE-2025-12863

[1] https://salsa.debian.org/xml-sgml-team/libxml2/-/commit/66caa6af18f3e03680b27fa11c3fc0e27e314b2e
---
 .../libraries/libxml2/CVE-2025-12863.patch    | 49 +++++++++++++++++++
 pkgs/development/libraries/libxml2/common.nix |  7 ++-
 2 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libxml2/CVE-2025-12863.patch

diff --git a/pkgs/development/libraries/libxml2/CVE-2025-12863.patch b/pkgs/development/libraries/libxml2/CVE-2025-12863.patch
new file mode 100644
index 000000000000..45dcc5ffe2db
--- /dev/null
+++ b/pkgs/development/libraries/libxml2/CVE-2025-12863.patch
@@ -0,0 +1,49 @@
+From 0bdccc7ea453df4030787da073f55f2d7b10803a Mon Sep 17 00:00:00 2001
+From: Ahmed Lekssays <lekssaysahmed@gmail.com>
+Date: Thu, 6 Nov 2025 11:22:01 +0300
+Subject: [PATCH] Fix UAF in xmlSetTreeDoc() - Issue #1012
+
+---
+ tree.c | 16 +++++++++++++++-
+ 1 file changed, 15 insertions(+), 1 deletion(-)
+
+diff --git a/tree.c b/tree.c
+index e4fd0d6e5..bd345ae25 100644
+--- a/tree.c
++++ b/tree.c
+@@ -2586,10 +2586,12 @@ xmlNodeSetDoc(xmlNodePtr node, xmlDocPtr doc) {
+ int
+ xmlSetTreeDoc(xmlNode *tree, xmlDoc *doc) {
+     int ret = 0;
++    xmlDocPtr oldDoc;
+ 
+     if ((tree == NULL) || (tree->type == XML_NAMESPACE_DECL))
+ 	return(0);
+-    if (tree->doc == doc)
++    oldDoc = tree->doc;
++    if (oldDoc == doc)
+         return(0);
+ 
+     if (tree->type == XML_ELEMENT_NODE) {
+@@ -2617,6 +2619,18 @@ xmlSetTreeDoc(xmlNode *tree, xmlDoc *doc) {
+     if (xmlNodeSetDoc(tree, doc) < 0)
+         ret = -1;
+ 
++    /*
++     * Reconcile namespaces when moving between documents.
++     * This prevents use-after-free when namespaces from the old
++     * document are accessed after the old document is freed.
++     */
++    if ((ret == 0) && (oldDoc != doc) && (tree->type == XML_ELEMENT_NODE)) {
++        if (xmlReconciliateNs(doc, tree) < 0) {
++            /* Reconciliation failed, but document was already changed */
++            ret = -1;
++        }
++    }
++
+     return(ret);
+ }
+ 
+-- 
+GitLab
+
diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 4b2f04bbc8f0..0746cfc42f73 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -49,7 +49,12 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optional (enableStatic && enableShared) "static";
   outputMan = "bin";
 
-  patches = [ ] ++ extraPatches;
+  patches = [
+    # https://gitlab.gnome.org/GNOME/libxml2/-/merge_requests/349
+    # debian already uses this patch, despite it not being merged upstream
+    ./CVE-2025-12863.patch
+  ]
+  ++ extraPatches;
 
   strictDeps = true;
 
