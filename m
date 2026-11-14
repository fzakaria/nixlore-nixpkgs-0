From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: fix chromium patches
Date: Sat, 14 Nov 2026 20:11:23 +0000
Message-ID: <588325.patch.90e5e20ab0b9@nixpkgs.nixlore.dev>
In-Reply-To: <588325@nixpkgs.nixlore.dev>
References: <588325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588325/commits/90e5e20ab0b9541e525dfafd567bc09acd470afb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df8291edb6bb772fd7a20274ca38452c18101760)
---
 ...onfusion-in-xsltParseTemplateContent.patch | 33 +++++++++++++++++++
 pkgs/by-name/li/libxslt/package.nix           | 27 +++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/li/libxslt/0006-Fix-type-confusion-in-xsltParseTemplateContent.patch

diff --git a/pkgs/by-name/li/libxslt/0006-Fix-type-confusion-in-xsltParseTemplateContent.patch b/pkgs/by-name/li/libxslt/0006-Fix-type-confusion-in-xsltParseTemplateContent.patch
new file mode 100644
index 000000000000..8d4a66c664bb
--- /dev/null
+++ b/pkgs/by-name/li/libxslt/0006-Fix-type-confusion-in-xsltParseTemplateContent.patch
@@ -0,0 +1,33 @@
+diff --git a/libxslt/xslt.c b/libxslt/xslt.c
+index 6532f976..fed69cef 100644
+--- a/libxslt/xslt.c
++++ b/libxslt/xslt.c
+@@ -5019,7 +5019,8 @@ xsltParseTemplateContent(xsltStylesheetPtr style, xmlNodePtr templ) {
+ 		goto skip_children;
+ 	    }
+ 	}
+-	else if ((cur->ns != NULL) && (style->nsDefs != NULL) &&
++	else if ((cur->type == XML_ELEMENT_NODE) && (cur->ns != NULL) &&
++	    (style->nsDefs != NULL) &&
+ 	    (xsltCheckExtPrefix(style, cur->ns->prefix)))
+ 	{
+ 	    /*
+@@ -5047,10 +5048,16 @@ xsltParseTemplateContent(xsltStylesheetPtr style, xmlNodePtr templ) {
+ 	    }
+ 	}
+ 	/*
+-	 * Skip to next node
++	 * Skip to next node. DTD-related nodes are explicitly skipped because
++	 * they lack the `ns` field found in `xmlNode` and `xmlAttr`. While
++	 * they share a common header with `xmlNode`, accessing their fields
++	 * as if they were elements can lead to type confusion.
+ 	 */
+ 	if (cur->children != NULL) {
+-	    if (cur->children->type != XML_ENTITY_DECL) {
++	    if ((cur->type != XML_ENTITY_DECL) &&
++	        (cur->type != XML_DTD_NODE) &&
++	        (cur->type != XML_ELEMENT_DECL) &&
++	        (cur->type != XML_ATTRIBUTE_DECL)) {
+ 		cur = cur->children;
+ 		continue;
+ 	    }
diff --git a/pkgs/by-name/li/libxslt/package.nix b/pkgs/by-name/li/libxslt/package.nix
index 6de4895cf7bc..d7b10002cfb6 100644
--- a/pkgs/by-name/li/libxslt/package.nix
+++ b/pkgs/by-name/li/libxslt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   autoreconfHook,
   libxml2,
@@ -37,8 +38,34 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Fix use-after-free with key data stored cross-RVT
     # https://gitlab.gnome.org/GNOME/libxslt/-/issues/144
+    # CVE-2025-10911
     # Source: https://gitlab.gnome.org/GNOME/libxslt/-/merge_requests/77
+    # Identical to https://chromium.googlesource.com/chromium/src/+/b124f80df73fe467ac48846536e2542acfc3be20/third_party/libxslt/chromium/0004-Use-a-dedicated-node-type-to-maintain-the-list-of-ca.patch
     ./77-Use-a-dedicated-node-type-to-maintain-the-list-of-cached-rv-ts.patch
+
+    (fetchpatch {
+      # listed as CVE-2026-11196 in Chromium, CVE-2026-43703 for ios, no CVE for libxslt
+      # https://gitlab.gnome.org/GNOME/libxslt/-/work_items/171
+      url = "https://chromium.googlesource.com/chromium/src/+/b124f80df73fe467ac48846536e2542acfc3be20/third_party/libxslt/chromium/0005-Verify-dictionary-ownership-before-aliasing-attribut.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-aXrO+zYhz+71jvD3sWhaWJofnDTxZpgxZNNWAUDlc9o=";
+    })
+    # https://chromium.googlesource.com/chromium/src/+/b124f80df73fe467ac48846536e2542acfc3be20/third_party/libxslt/chromium/0006-Fix-type-confusion-in-xsltParseTemplateContent.patch
+    # the patch as fetched from google fails to apply, probably because of changed tab/space formatting
+    # listed as CVE-2026-9947 in Chromium, CVE-2026-43706 for ios, no CVE for libxslt
+    ./0006-Fix-type-confusion-in-xsltParseTemplateContent.patch
+    (fetchpatch {
+      # apparently not known upstream at libxslt
+      url = "https://chromium.googlesource.com/chromium/src/+/b124f80df73fe467ac48846536e2542acfc3be20/third_party/libxslt/chromium/0007-Return-an-empty-node-set-from-document-function-with-invalid-uri.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-e5HOJgRCtM0/2LAJ6bgcoDartN+Ax6OVLQrlrtqkiBM=";
+    })
+    (fetchpatch {
+      # https://gitlab.gnome.org/GNOME/libxslt/-/work_items/183
+      url = "https://chromium.googlesource.com/chromium/src/+/b124f80df73fe467ac48846536e2542acfc3be20/third_party/libxslt/chromium/0008-Fix-use-after-free-in-direct-pattern-match-cache.patch?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-BxgQSitPAdkv4o9iIJKtlUwwlqDHWJPFMUS7+BPjMoI=";
+    })
   ];
 
   strictDeps = true;
