From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] findXMLCatalogs: move to by-name
Date: Wed, 16 Jul 2025 20:24:43 +0000
Message-ID: <425903.patch.90fd4da6ee18@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/90fd4da6ee188aa7a3f7cb4ba1a33c3390afbde9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/find-xml-catalogs.sh          | 22 -------------------
 pkgs/by-name/fi/findXMLCatalogs/hook.sh       | 22 +++++++++++++++++++
 pkgs/by-name/fi/findXMLCatalogs/package.nix   |  1 +
 pkgs/top-level/all-packages.nix               |  4 ----
 4 files changed, 23 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/find-xml-catalogs.sh
 create mode 100644 pkgs/by-name/fi/findXMLCatalogs/hook.sh
 create mode 100644 pkgs/by-name/fi/findXMLCatalogs/package.nix

diff --git a/pkgs/build-support/setup-hooks/find-xml-catalogs.sh b/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
deleted file mode 100644
index f446a6f27fd9..000000000000
--- a/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
+++ /dev/null
@@ -1,22 +0,0 @@
-addXMLCatalogs () {
-    local d i
-    # ‘xml/dtd’ and ‘xml/xsl’ are deprecated. Catalogs should be
-    # installed underneath ‘share/xml’.
-    for d in $1/share/xml $1/xml/dtd $1/xml/xsl; do
-        if [ -d $d ]; then
-            for i in $(find $d -name catalog.xml); do
-                XML_CATALOG_FILES+=" $i"
-            done
-        fi
-    done
-}
-
-if [ -z "${libxmlHookDone-}" ]; then
-    libxmlHookDone=1
-
-    # Set up XML_CATALOG_FILES.  An empty initial value prevents
-    # xmllint and xsltproc from looking in /etc/xml/catalog.
-    export XML_CATALOG_FILES=''
-    if [ -z "$XML_CATALOG_FILES" ]; then XML_CATALOG_FILES=" "; fi
-    addEnvHooks "$hostOffset" addXMLCatalogs
-fi
diff --git a/pkgs/by-name/fi/findXMLCatalogs/hook.sh b/pkgs/by-name/fi/findXMLCatalogs/hook.sh
new file mode 100644
index 000000000000..f446a6f27fd9
--- /dev/null
+++ b/pkgs/by-name/fi/findXMLCatalogs/hook.sh
@@ -0,0 +1,22 @@
+addXMLCatalogs () {
+    local d i
+    # ‘xml/dtd’ and ‘xml/xsl’ are deprecated. Catalogs should be
+    # installed underneath ‘share/xml’.
+    for d in $1/share/xml $1/xml/dtd $1/xml/xsl; do
+        if [ -d $d ]; then
+            for i in $(find $d -name catalog.xml); do
+                XML_CATALOG_FILES+=" $i"
+            done
+        fi
+    done
+}
+
+if [ -z "${libxmlHookDone-}" ]; then
+    libxmlHookDone=1
+
+    # Set up XML_CATALOG_FILES.  An empty initial value prevents
+    # xmllint and xsltproc from looking in /etc/xml/catalog.
+    export XML_CATALOG_FILES=''
+    if [ -z "$XML_CATALOG_FILES" ]; then XML_CATALOG_FILES=" "; fi
+    addEnvHooks "$hostOffset" addXMLCatalogs
+fi
diff --git a/pkgs/by-name/fi/findXMLCatalogs/package.nix b/pkgs/by-name/fi/findXMLCatalogs/package.nix
new file mode 100644
index 000000000000..0b52c9b22cd9
--- /dev/null
+++ b/pkgs/by-name/fi/findXMLCatalogs/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "find-xml-catalogs-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c3a862ae6a65..cee2a9ac21f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -801,10 +801,6 @@ with pkgs;
   # intended to be used like nix-build -E 'with import <nixpkgs> { }; enableDebugging fooPackage'
   enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
 
-  findXMLCatalogs = makeSetupHook {
-    name = "find-xml-catalogs-hook";
-  } ../build-support/setup-hooks/find-xml-catalogs.sh;
-
   wrapGAppsHook3 = wrapGAppsNoGuiHook.override {
     isGraphical = true;
   };
