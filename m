From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/doc-support: Add official styleguide rendered for documentation
Date: Sun, 27 Sep 2026 14:18:05 +0000
Message-ID: <567515.patch.b28cf40e4803@nixpkgs.nixlore.dev>
In-Reply-To: <567515@nixpkgs.nixlore.dev>
References: <567515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567515/commits/b28cf40e48038ec98e68b47ee50e8f19df7f2aa5
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it uses pandoc.
---
 doc/doc-support/header-styleguide.html | 10 ++++++++++
 doc/doc-support/header.html            |  5 ++++-
 doc/doc-support/package.nix            |  3 +++
 doc/doc-support/style-guide-style.html | 10 ++++++++++
 4 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 doc/doc-support/header-styleguide.html
 create mode 100644 doc/doc-support/style-guide-style.html

diff --git a/doc/doc-support/header-styleguide.html b/doc/doc-support/header-styleguide.html
new file mode 100644
index 000000000000..d840e39cb574
--- /dev/null
+++ b/doc/doc-support/header-styleguide.html
@@ -0,0 +1,10 @@
+
+<div class="manual-header">
+    <nav class="manual-header--tabs">
+        <a class="manual-header--tab" href="index.html">Nixpkgs</a>
+        <a class="manual-header--tab" href="https://nixos.org/manual/nixos/stable/">NixOS</a>
+        <a class="manual-header--tab manual-header--tab-active" href="styleguide.html">Styleguide</a>
+
+    </nav>
+    <span class="manual-header--title">Nixpkgs Styleguide</span>
+</div>
diff --git a/doc/doc-support/header.html b/doc/doc-support/header.html
index 1c42f4adcf11..9a3e98de2d2f 100644
--- a/doc/doc-support/header.html
+++ b/doc/doc-support/header.html
@@ -1,7 +1,10 @@
+
 <div class="manual-header">
     <nav class="manual-header--tabs">
-        <a class="manual-header--tab manual-header--tab-active" href="#">Nixpkgs</a>
+        <a class="manual-header--tab manual-header--tab-active" href="index.html">Nixpkgs</a>
         <a class="manual-header--tab" href="https://nixos.org/manual/nixos/stable/">NixOS</a>
+        <a class="manual-header--tab" href="styleguide.html">Styleguide</a>
+
     </nav>
     <span class="manual-header--title">Nixpkgs Manual</span>
 </div>
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 5533a4ca38c9..6418db2ce955 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -16,6 +16,7 @@
   roboto,
   treefmt,
   nixosOptionsDoc,
+  pandoc,
 }:
 stdenvNoCC.mkDerivation (
   finalAttrs:
@@ -106,6 +107,7 @@ stdenvNoCC.mkDerivation (
         ${documentation-highlighter}/loader.js
 
       cp -t out ./style.css ./anchor.min.js ./anchor-use.js
+      ${pandoc}/bin/pandoc --include-in-header=${./style-guide-style.html} --include-before-body=${./header-styleguide.html} ${../styleguide.md}  > out/styleguide.html
 
       nixos-render-docs manual html \
         --manpage-urls ./manpage-urls.json \
@@ -141,6 +143,7 @@ stdenvNoCC.mkDerivation (
 
       mkdir -p $out/nix-support/
       echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
+      echo "styleguide.html" >> $out/nix-support/hydra-build-products
       echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
 
       runHook postInstall
diff --git a/doc/doc-support/style-guide-style.html b/doc/doc-support/style-guide-style.html
new file mode 100644
index 000000000000..98c1eb2d8e1f
--- /dev/null
+++ b/doc/doc-support/style-guide-style.html
@@ -0,0 +1,10 @@
+<link rel="stylesheet" type="text/css" href="style.css">
+
+<style>
+  body{
+      padding:0;
+  }
+  #assumptions-about-the-reader{
+      margin-top: 3em;
+  }
+</style>
