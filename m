From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcss: vendor patches (no longer exist on server)
Date: Fri, 22 May 2026 13:29:00 +0000
Message-ID: <523037.patch.4fef53dba2e8@nixpkgs.nixlore.dev>
In-Reply-To: <523037@nixpkgs.nixlore.dev>
References: <523037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523037/commits/4fef53dba2e8925a75c9b707e9e08161e4ef3da5
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 .../fix-calloc-transposed-args-computed.patch | 11 +++++++
 .../fix-calloc-transposed-args-select.patch   | 29 +++++++++++++++++++
 pkgs/by-name/li/libcss/package.nix            | 12 ++------
 3 files changed, 42 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/li/libcss/fix-calloc-transposed-args-computed.patch
 create mode 100644 pkgs/by-name/li/libcss/fix-calloc-transposed-args-select.patch

diff --git a/pkgs/by-name/li/libcss/fix-calloc-transposed-args-computed.patch b/pkgs/by-name/li/libcss/fix-calloc-transposed-args-computed.patch
new file mode 100644
index 000000000000..1bec9eeffaf4
--- /dev/null
+++ b/pkgs/by-name/li/libcss/fix-calloc-transposed-args-computed.patch
@@ -0,0 +1,11 @@
+--- a/src/select/computed.c
++++ b/src/select/computed.c
+@@ -73,7 +73,7 @@
+ 	if (result == NULL)
+ 		return CSS_BADPARM;
+ 
+-	s = calloc(sizeof(css_computed_style), 1);
++	s = calloc(1, sizeof(css_computed_style));
+ 	if (s == NULL)
+ 		return CSS_NOMEM;
+ 
diff --git a/pkgs/by-name/li/libcss/fix-calloc-transposed-args-select.patch b/pkgs/by-name/li/libcss/fix-calloc-transposed-args-select.patch
new file mode 100644
index 000000000000..8a23e7e813bc
--- /dev/null
+++ b/pkgs/by-name/li/libcss/fix-calloc-transposed-args-select.patch
@@ -0,0 +1,29 @@
+--- a/src/select/select.c
++++ b/src/select/select.c
+@@ -138,7 +138,7 @@
+ {
+ 	struct css_node_data *nd;
+ 
+-	nd = calloc(sizeof(struct css_node_data), 1);
++	nd = calloc(1, sizeof(struct css_node_data));
+ 	if (nd == NULL) {
+ 		return CSS_NOMEM;
+ 	}
+@@ -234,7 +234,7 @@
+ 	if (result == NULL)
+ 		return CSS_BADPARM;
+ 
+-	c = calloc(sizeof(css_select_ctx), 1);
++	c = calloc(1, sizeof(css_select_ctx));
+ 	if (c == NULL)
+ 		return CSS_NOMEM;
+ 
+@@ -613,7 +613,7 @@
+ 	*node_bloom = NULL;
+ 
+ 	/* Create the node's bloom */
+-	bloom = calloc(sizeof(css_bloom), CSS_BLOOM_SIZE);
++	bloom = calloc(CSS_BLOOM_SIZE, sizeof(css_bloom));
+ 	if (bloom == NULL) {
+ 		return CSS_NOMEM;
+ 	}
diff --git a/pkgs/by-name/li/libcss/package.nix b/pkgs/by-name/li/libcss/package.nix
index 54c0ce25bb31..9e749639bcfb 100644
--- a/pkgs/by-name/li/libcss/package.nix
+++ b/pkgs/by-name/li/libcss/package.nix
@@ -22,18 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # select: computed: Squash -Wcalloc-transposed-args (gcc-14)
     # remove on next release
-    (fetchpatch {
-      name = "fix-calloc-transposed-args-computed.patch";
-      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=0541e18b442d2f46abc0f0b09e0db950e1b657e5";
-      hash = "sha256-6nrT1S1E+jU6UDr3BZo9GH8jcSiIwTNLnmI1rthhhws=";
-    })
+    ./fix-calloc-transposed-args-computed.patch
     # select: select: Squash -Wcalloc-transposed-args (gcc-14)
     # remove on next release
-    (fetchpatch {
-      name = "fix-calloc-transposed-args-select.patch";
-      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=8619d09102d6cc34d63fe87195c548852fc93bf4";
-      hash = "sha256-Clkhw/n/+NQR/T8Gi+2Lc1Neq5dWsNKM8RqieYuTnzQ=";
-    })
+    ./fix-calloc-transposed-args-select.patch
   ];
 
   nativeBuildInputs = [ pkg-config ];
