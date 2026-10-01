From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarto: fix running with syntax-highlighting
Date: Thu, 01 Oct 2026 19:04:24 +0000
Message-ID: <569134.patch.96c4fa13311a@nixpkgs.nixlore.dev>
In-Reply-To: <569134@nixpkgs.nixlore.dev>
References: <569134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569134/commits/96c4fa13311a127b29ea404f53593151049efea6
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarto/package.nix      |  8 +++++
 pkgs/by-name/qu/quarto/pandoc-3.7.patch | 45 +++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/qu/quarto/pandoc-3.7.patch

diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
index 30ecca6d5ea9..f31f844cbafc 100644
--- a/pkgs/by-name/qu/quarto/package.nix
+++ b/pkgs/by-name/qu/quarto/package.nix
@@ -59,6 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
     finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
+  patches = [
+    (
+      # This patch should be dropped when pandoc updates to 3.8
+      assert lib.versionOlder pandoc.version "3.8";
+      ./pandoc-3.7.patch
+    )
+  ];
+
   # the macOS tarball unpacks flat instead of into a versioned directory
   sourceRoot = if stdenv.hostPlatform.isDarwin then "." else "quarto-${finalAttrs.version}";
 
diff --git a/pkgs/by-name/qu/quarto/pandoc-3.7.patch b/pkgs/by-name/qu/quarto/pandoc-3.7.patch
new file mode 100644
index 000000000000..d2c22b1ae045
--- /dev/null
+++ b/pkgs/by-name/qu/quarto/pandoc-3.7.patch
@@ -0,0 +1,45 @@
+diff --git a/bin/quarto.js b/bin/quarto.js
+index b68ea22..18781d7 100644
+--- a/bin/quarto.js
++++ b/bin/quarto.js
+@@ -19487,7 +19487,7 @@ var init_constants6 = __esm({
+     kPaperSize = "papersize";
+     kLogFile = "log-file";
+     kHighlightStyle = "highlight-style";
+-    kSyntaxHighlighting = "syntax-highlighting";
++    kSyntaxHighlighting = "highlight-style";
+     kDefaultImageExtension = "default-image-extension";
+     kLogo = "logo";
+     kLinkColor = "linkcolor";
+@@ -143675,7 +143675,7 @@ async function textPreviewHtml(file, req) {
+   const cmd = [pandocBinaryPath()];
+   cmd.push("--to", "html");
+   cmd.push(
+-    "--syntax-highlighting",
++    "--highlight-style",
+     textHighlightThemePath("atom-one", darkMode ? "dark" : "light")
+   );
+   cmd.push("--standalone");
+@@ -143746,7 +143746,7 @@ ${jsInit}`;
+     cmd.push("--lua-filter");
+     cmd.push(filter3);
+     if (highlightPath) {
+-      cmd.push("--syntax-highlighting");
++      cmd.push("--highlight-style");
+       cmd.push(highlightPath);
+     }
+     cmd.push("--mathjax");
+diff --git a/share/filters/modules/jog.lua b/share/filters/modules/jog.lua
+index a354757..00d48c3 100644
+--- a/share/filters/modules/jog.lua
++++ b/share/filters/modules/jog.lua
+@@ -115,6 +115,9 @@ local function recurse (element, tp, jogger)
+     end
+   elseif tp == 'Row' or tp == 'pandoc Row' then
+     element.cells    = jogger(element.cells)
++  elseif tp == 'pandoc TableBody' or tp == 'TableBody' then
++    element.head = jogger(element.head)
++    element.body = jogger(element.body)
+   elseif tp == 'pandoc TableHead' or tp == 'pandoc TableFoot' or
+          tp == 'TableHead' or tp == 'TableFoot' then
+     element.rows    = jogger(element.rows)
